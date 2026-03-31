FROM node:20-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY index.html vite.config.ts tsconfig.json ./
COPY src ./src

RUN npm run build

FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="silver-image-architect"
LABEL org.opencontainers.image.description="Demo React + Nginx para reto Dev Ops CoE"

COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
