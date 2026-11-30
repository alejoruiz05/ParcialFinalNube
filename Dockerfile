FROM node:22-alpine

WORKDIR /app

COPY app/ ./

EXPOSE 80

CMD ["node", "server.js"]