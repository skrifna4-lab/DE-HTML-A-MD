---
tab: 2) Instalación
title: Construcción y Prueba Docker
badge: Puerto 8080
icon: terminal-square
---

### Paso 1: Construir y arrancar el contenedor

```bash
git clone https://github.com/skrifna4-lab/DE-HTML-A-MD.git
cd DE-HTML-A-MD
docker build -t html-to-md .
docker run -d -p 8080:8080 html-to-md
```

### Paso 2: Convertir HTML a Markdown

```bash
curl -X POST http://localhost:8080/convert -d "<h1>Hola SKRIFNA</h1><p>Texto limpio</p>"
```
