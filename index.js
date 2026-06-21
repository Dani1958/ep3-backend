const express = require('express');
const cors = require('cors');
const app = express();

app.use(cors());
app.use(express.json());

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', servicio: 'backend', version: '1.0' });
});

app.get('/api/datos', (req, res) => {
  res.json({ mensaje: 'Hola desde el backend en AWS EKS', equipo: 'Innovatech Chile' });
});

app.listen(3000, () => {
  console.log('Backend corriendo en puerto 3000');
});