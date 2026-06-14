# Tahap 1: Build aplikasi
FROM node:18-alpine AS builder
WORKDIR /app
# Salin package.json terlebih dahulu untuk caching yang efisien
COPY package.json ./
RUN npm install
# Salin seluruh sisa kode sumber
COPY . .
RUN npm run build

# Tahap 2: Serve build dengan Nginx
FROM nginx:alpine
# Salin hasil build dari tahap 1 ke folder Nginx
COPY --from=builder /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]