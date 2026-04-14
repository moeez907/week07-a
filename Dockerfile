# Stage 1: Build
FROM node:alpine AS build-stage

WORKDIR /app

COPY package.json .
RUN npm install

COPY . .

RUN npx parcel build "/app/source/index.html" --dist-dir "mydist" --public-url "/"

# Stage 2: Serve
FROM nginx:latest

COPY --from=build-stage /app/mydist/ /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]