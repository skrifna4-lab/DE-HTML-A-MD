---
tab: 1) Información
title: Conversor HTTP HTML a Markdown v2
icon: file-text
callout:
  label: Ideal para Pipelines IA & Scraping
  text: Transforma documentos HTML pesados en Markdown liviano para reducir tokens antes de enviarlos a modelos de lenguaje.
---

**DE-HTML-A-MD** es un microservicio minimalista autocontenido en **Dockerfile (Golang Alpine)** usando `github.com/JohannesKaufmann/html-to-markdown/v2`.

| Endpoint | Método | Entrada | Salida |
| :--- | :--- | :--- | :--- |
| `/convert` | `POST` | `text/html` | `text/markdown; charset=utf-8` |
