# Use Node.js 24 Alpine as base
FROM node:24-alpine

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the app
COPY . .

# Expose the default Next.js port
EXPOSE 3000

# Start the app
CMD ["npm", "run", "dev"]
