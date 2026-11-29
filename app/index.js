const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.send('<h1>Hello from Jhansi - EKS Monitoring Demo</h1><p>App running on Kubernetes + EKS</p>');
});

app.get('/health', (req, res) => {
  res.json({ status: 'UP', service: 'jhansi-eks-app' });
});

app.listen(port, () => {
  console.log(`App listening on port ${port}`);
});
