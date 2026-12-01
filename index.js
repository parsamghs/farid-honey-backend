import config from './src/Config/index.js';
import app from './src/app.js';

const port = config.port;

app.listen(port, '127.0.0.1', () => {
  console.log(`Server is running`);
});
