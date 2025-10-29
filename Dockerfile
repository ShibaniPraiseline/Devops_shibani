FROM node:18-alpine
WORKDIR /app
COPY package.*.json ./
RUN npm install
COPY ..
RUN npm build
RUN npm install -g serve
EXPOSE 3000
cmd["serve","-g","build","-l","3000"]