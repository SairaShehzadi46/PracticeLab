
# Use Node.js as the base image
FROM node:22-bookworm-slim

# Set working directory inside the container
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install production dependencies
RUN npm install --omit=dev

# Copy the complete application
COPY . .

# Set production environment
ENV NODE_ENV=production

# Application port
ENV PORT=3000

# Expose application port
EXPOSE 3000

# Start Node.js application
CMD ["npm", "start"]
