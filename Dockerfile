# Étape 1 : génération du site (CV × thèmes × langues + page d'accueil)
FROM node:20-bookworm-slim AS generation
WORKDIR /app
COPY package.json ./
RUN PUPPETEER_SKIP_DOWNLOAD=1 npm install --no-audit --no-fund
COPY .scripts ./.scripts
COPY page ./page
COPY exemple ./exemple
# Pour votre propre CV : --build-arg CV_FR=… --build-arg CV_EN=… (fichiers copiés dans exemple/)
ARG CV_FR=exemple/cv-fictif.fr.json
ARG CV_EN=exemple/cv-fictif.en.json
RUN CV_FR=$CV_FR CV_EN=$CV_EN bash .scripts/generate.sh

# Étape 2 : service web statique
FROM nginx:alpine
COPY --from=generation /app/site /usr/share/nginx/html
