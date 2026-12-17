# Étape 1 : build de l'application Angular
FROM node:24-alpine AS build
WORKDIR /app

# Les dépendances sont copiées à part pour profiter du cache Docker
COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Étape 2 : service des fichiers statiques avec Nginx
FROM nginx:1.27-alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
# Depuis Angular 17+, index.html est généré dans le sous-dossier "browser"
COPY --from=build /app/dist/olympic-games-starter/browser /app
EXPOSE 80
