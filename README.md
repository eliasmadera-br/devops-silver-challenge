# Image Architect — SILVER

Contenedor Docker de una **SPA React** (Vite) servida con **Nginx**. Sirve para practicar capas de imagen, etiquetado y caché de build.

## Qué hace el contenedor

- En **build**: instala dependencias con Node, compila el front a archivos estáticos en `dist/`.
- En **runtime**: Nginx Alpine sirve esos archivos en el puerto **80** (HTTP).

Instrucciones usadas en el `Dockerfile`: `FROM`, `WORKDIR`, `COPY`, `RUN`, `LABEL`, `EXPOSE`, `CMD`.

## Ejecutar

```bash
docker run --rm -p 8080:80 silver-image-architect:1.0.0
```

Abre en el navegador: `http://localhost:8080`.
