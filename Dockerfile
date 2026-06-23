# syntax=docker/dockerfile:1
# Paso 1: Entorno de construcción
FROM golang:alpine AS builder
WORKDIR /app

# Inicializar el módulo de Go
RUN go mod init api-conversor

# Escribir el código de la API (v2) directamente dentro de Docker
RUN cat <<'EOF' > main.go
package main

import (
	"io"
	"log"
	"net/http"
	htmltomarkdown "github.com/JohannesKaufmann/html-to-markdown/v2"
)

func convertHandler(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		http.Error(w, "Usa POST", http.StatusMethodNotAllowed)
		return
	}

	htmlBytes, _ := io.ReadAll(r.Body)
	defer r.Body.Close()

	// Usando la sintaxis v2 de la documentación oficial
	markdown, err := htmltomarkdown.ConvertString(string(htmlBytes))
	if err != nil {
		http.Error(w, "Error interno", http.StatusInternalServerError)
		return
	}

	w.Header().Set("Content-Type", "text/markdown; charset=utf-8")
	w.WriteHeader(http.StatusOK)
	w.Write([]byte(markdown))
}

func main() {
	http.HandleFunc("/convert", convertHandler)
	log.Println("API v2 lista en el puerto 8080...")
	http.ListenAndServe(":8080", nil)
}
EOF

# Descargar la librería v2 oficial automáticamente basándose en el código
RUN go mod tidy

# Compilar el binario
RUN CGO_ENABLED=0 GOOS=linux go build -o conversor .

# Paso 2: Crear la imagen final super ligera para Dokploy
FROM alpine:latest  
WORKDIR /app

# Traer el binario compilado
COPY --from=builder /app/conversor .

# Abrir el puerto 8080
EXPOSE 8080

# Ejecutar
CMD ["./conversor"]
