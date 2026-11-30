
const http = require('http');
const fs = require('fs');
const path = require('path');

const PORT = 80;

const server = http.createServer(async (req, res) => {

  const pathname = new URL(
    req.url,
    'http://localhost'
  ).pathname;

  if (pathname === '/metadata') {

    res.setHeader('Content-Type', 'application/json');
    res.setHeader('Cache-Control', 'no-store');

    try {

      const uri = process.env.ECS_CONTAINER_METADATA_URI_V4;

      if (!uri) {
        throw new Error('No estamos dentro de ECS');
      }

      const response = await fetch(`${uri}/task`, {
        signal: AbortSignal.timeout(3000)
      });

      if (!response.ok) {
        throw new Error('Error consultando ECS');
      }

      const data = await response.json();

      res.end(JSON.stringify({
        taskId: data.TaskARN.split('/').pop(),
        availabilityZone: data.AvailabilityZone || 'No disponible'
      }));

    } catch (error) {

      res.end(JSON.stringify({
        taskId: 'No disponible',
        availabilityZone: 'No disponible'
      }));

    }

    return;
  }

  if (pathname === '/' || pathname === '/index.html') {

    res.setHeader('Content-Type', 'text/html; charset=utf-8');

    fs.readFile(
      path.join(__dirname, 'index.html'),
      (error, content) => {

        if (error) {
          res.statusCode = 500;
          res.end('Error cargando la pagina');
          return;
        }

        res.end(content);

      }
    );

    return;
  }

  res.statusCode = 404;
  res.end('Not found');

});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Servidor iniciado en puerto ${PORT}`);
});
