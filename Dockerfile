FROM node:24-alpine

WORKDIR /app

COPY package.json package-lock.json /app/
RUN npm ci

COPY . /app
RUN npm run prod

RUN npm ci --omit=dev && npm cache clean --force

ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "bin/wikibattle.js"]
