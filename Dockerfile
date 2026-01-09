# node version
FROM node:22-alpine

# working directory
WORKDIR /app

# Copy package.json
COPY package*.json ./

# Install dependencies
RUN npm install

# copy
COPY . .

# port 5173
EXPOSE 5173

# run dev
CMD ["npm", "run", "dev", "--", "--host"]

