'use strict';
// La ruta del proyecto puede contener espacios, tildes o caracteres de consola.
// Solo se abre la guía que acompaña al lanzador. No se interpretan argumentos.
const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');
const { pathToFileURL } = require('url');

function comando(sistema, archivo, windows) {
  const url = pathToFileURL(archivo).href;
  if (sistema === 'win32') {
    return [path.win32.join(windows, 'System32', 'rundll32.exe'),
      ['url.dll,FileProtocolHandler', url]];
  }
  if (sistema === 'linux') return ['/usr/bin/xdg-open', [url]];
  throw new Error('En este sistema abre la guía directamente.');
}

function ayuda() {
  const archivo = path.resolve(__dirname, '..', 'AYUDA.html');
  function informar(error) {
    console.error('Fallera Studio · ' + error.message);
    console.error('En Fallera, pulsa Carpeta del juego y abre AYUDA.html con tu navegador.');
    process.exitCode = 1;
  }
  try {
    if (!fs.statSync(archivo).isFile()) throw new Error('Falta AYUDA.html en el proyecto.');
    const [programa, args] = comando(process.platform, archivo, process.env.SystemRoot || 'C:\\Windows');
    const visor = spawn(programa, args, {shell: false, windowsHide: true, stdio: 'ignore'});
    visor.once('error', informar);
    visor.once('exit', codigo => {
      if (codigo !== 0) informar(new Error('El sistema no pudo abrir el navegador.'));
    });
  } catch (error) {
    informar(error);
  }
}

if (require.main === module) ayuda();
module.exports = { comando, ayuda };
