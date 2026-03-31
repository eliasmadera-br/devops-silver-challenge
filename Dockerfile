# Etapa de compilación: dependencias + build de la SPA React (Vite)
FROM node:20-alpine AS builder

WORKDIR /app

# Copiar primero solo manifiestos → maximiza uso de caché si no cambian dependencias
COPY package.json package-lock.json ./

RUN npm ci

# Código fuente (capas posteriores se invalidan solo cuando cambia el código)
COPY index.html vite.config.ts tsconfig.json ./
COPY src ./src

RUN npm run build

# Imagen final: Nginx sirve archivos estáticos (imagen pequeña, sin Node en runtime)
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="silver-image-architect"
LABEL org.opencontainers.image.description="Demo React + Nginx para reto Image Architect"

COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
