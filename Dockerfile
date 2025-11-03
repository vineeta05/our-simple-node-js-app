# Base image
FROM node:20-alpine

# Create app directory
RUN mkdir /app

# Set working directory
WORKDIR /app

# Copy package.json and install dependencies
COPY package.json /app
RUN npm install

# Copy all app files
COPY . /app

# Expose port 8080
EXPOSE 8080

# Start the server
CMD ["node", "server.js"]