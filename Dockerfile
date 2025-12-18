# Dockerfile
FROM node:20

WORKDIR /app

# Copy package files first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy app code
COPY . .

EXPOSE 3000
CMD ["node", "server.js"]
