import { readdirSync, statSync } from 'fs';
import { join, dirname } from 'path';
import { fileURLToPath } from 'url';
import { execSync } from 'child_process';

const __dirname = dirname(fileURLToPath(import.meta.url));
const reportsDir = join(__dirname, '..', 'cypress', 'reports');

const files = readdirSync(reportsDir)
  .filter((f) => f.endsWith('.html'))
  .map((f) => ({ name: f, path: join(reportsDir, f), mtime: statSync(join(reportsDir, f)).mtime }))
  .sort((a, b) => b.mtime - a.mtime);

const latest = files[0];
if (!latest) {
  console.log('No hay reportes HTML. Ejecuta primero: npm test o npm run test:report');
  process.exit(1);
}

const isWin = process.platform === 'win32';
if (isWin) {
  execSync(`start "" "${latest.path}"`, { stdio: 'inherit', shell: true });
} else {
  execSync(`open "${latest.path}"`, { stdio: 'inherit' });
}
console.log('Reporte abierto:', latest.name);
