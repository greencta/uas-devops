const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.json({
    status: 'Sukses',
    message: 'Aplikasi UAS S2 Berjalan di dalam Container!',
    timestamp: new Date()
  });
});

// Simulasi endpoint health check untuk Kubernetes/Docker
app.get('/health', (req, res) => {
  res.status(200).send('OK');
});

app.listen(port, () => {
  console.log(`App running on port ${port}`);
});