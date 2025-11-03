# Base image from Docker Hub
FROM node:alpine3.10

# Create app directory
RUN mkdir /app

# Set working directory
WORKDIR /app

# Copy package.json and install dependencies
COPY package.json /app
RUN npm install

# Copy all app files
COPY . /app

# Expose the port (OpenShift default)
EXPOSE 8080

# Start the server
CMD ["node", "server.js"]