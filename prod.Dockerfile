# stage 1 
FROM node:alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci

COPY src ./src
COPY public ./public
COPY index.html ./index.html
RUN npm run build

# Stage 2: production
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
ENTRYPOINT ["nginx", "-g", "daemon off;"]