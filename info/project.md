---
ficha_version: 2
slug: de-html-a-md
title: DE-HTML-A-MD
version: 2.0.0
owner: SKRIFNA
category: Digitalización
status: activo
visibility: public
featured: false
source: github
repo: skrifna4-lab/DE-HTML-A-MD
branch: main
license: MIT / Open-Source
build: passing
icon: file-code
images:
  cover: cover.webp
  og: og.jpg
  card: card.webp
diagram:
  title: MICROSERVICIO CONVERSOR HTML → MARKDOWN (GO)
  footer: Golang Alpine Multi-Stage · Puerto 8080 · POST /convert
  nodes:
    - id: req
      name: POST /convert
      role: Payload HTML
      tip: Recibe HTML crudo vía HTTP POST
    - id: go
      name: html-to-markdown v2
      role: Motor Go
      tip: Conversión limpia y ultrarrápida en memoria
      accent: true
    - id: md
      name: text/markdown
      role: Salida UTF-8
      tip: Markdown estructurado listo para LLMs o RAG
  edges:
    - from: req
      to: go
      label: Body HTML
    - from: go
      to: md
      label: ConvertString()
      accent: true
specs:
  platform: Go / Docker Alpine
  delivery: Microservicio Docker
  rating: 5
deliverables:
  - Dockerfile autocontenido con compilación Go multi-stage
  - Endpoint POST /convert devolviendo text/markdown UTF-8
stack:
  - name: Go
    ext: .GO
    role: Servidor HTTP y html-to-markdown/v2
    version: Alpine
    icon: go
  - name: Docker
    ext: DKR
    role: Imagen mínima lista para desplegar
    version: Multi-Stage
    icon: docker
ecosystem:
  - Go Microservice
  - Docker Alpine
  - RAG / LLM Prep
cta:
  title: Iniciar implementación
  badge: Disponible
  text: ¿Necesitas adaptar o desplegar este proyecto en tu propia infraestructura? Solicita soporte directo.
  guarantees:
    - icon: shield
      label: Soporte 1-a-1
    - icon: refresh-cw
      label: Updates incluidos
request_options:
  - Instalación y configuración asistida
  - Despliegue dedicado en VPS / Docker
  - Adaptación personalizada a tu flujo
card:
  summary: Microservicio ultrarrápido en Go empaquetado en Docker que convierte páginas HTML en Markdown limpio para pipelines IA/RAG.
  tag: Digitalización
  icon: file-code
---
