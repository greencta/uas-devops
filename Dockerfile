# Ambil OS Linux ringan yang sudah ada Node.js-nya
FROM node:18-alpine

# Bikin folder kerja di dalam container
WORKDIR /app

# Copy file package.json dulu biar install-nya cepat
COPY package*.json ./

# Install library yang dibutuhkan
RUN npm install

# Copy sisa semua kode (server.js, dll)
COPY . .

# Buka akses port 3000
EXPOSE 3000

# Perintah untuk menjalankan aplikasi
CMD ["node", "server.js"]