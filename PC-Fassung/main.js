// SILESCROW CUP – PC-Fassung (Windows). Startet das Spiel im eigenen Fenster (Vollbild, F11 wechselt).
// Das Spiel liegt im Programm (game/ in app.asar) – keine Mods, keine losen Dateien. Ein kleiner Server nur auf diesem PC (127.0.0.1)
// liefert die Dateien aus, damit Online-Spiel, Speichern und Service Worker wie im Browser funktionieren.
const { app, BrowserWindow, Menu } = require('electron');
const path = require('path'), fs = require('fs'), http = require('http');
const GAME = path.join(__dirname, 'game');
const TYPES = { '.html':'text/html; charset=utf-8', '.js':'text/javascript; charset=utf-8', '.json':'application/json', '.webmanifest':'application/manifest+json',
  '.png':'image/png', '.jpg':'image/jpeg', '.webp':'image/webp', '.svg':'image/svg+xml', '.mp3':'audio/mpeg', '.ico':'image/x-icon' };
app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required');
function startServer(){ return new Promise(res => {
  const srv = http.createServer((req, resp) => {
    let rel = decodeURIComponent((req.url || '/').split('?')[0]).replace(/^\/+/, ''); if (!rel || rel.endsWith('/')) rel += 'index.html';
    if (rel.includes('..')) { resp.writeHead(403); return resp.end(); }
    const f = path.join(GAME, rel);
    fs.stat(f, (err, st) => { if (err || !st.isFile()) { resp.writeHead(404); return resp.end(); }
      resp.writeHead(200, { 'Content-Type': TYPES[path.extname(f).toLowerCase()] || 'application/octet-stream', 'Content-Length': st.size, 'Cache-Control': 'no-store' });
      fs.createReadStream(f).pipe(resp); });
  });
  // feste Adresse, damit Spielstände (localStorage) beim nächsten Start wieder da sind
  srv.on('error', () => srv.listen(0, '127.0.0.1')); srv.listen(47821, '127.0.0.1', () => res(srv.address().port));
}); }
app.whenReady().then(async () => {
  Menu.setApplicationMenu(null);
  const port = await startServer();
  const win = new BrowserWindow({ width: 1600, height: 900, fullscreen: true, backgroundColor: '#0b1430', title: 'SILESCROW CUP',
    icon: path.join(__dirname, 'installer', 'icon.ico'), webPreferences: { contextIsolation: true, backgroundThrottling: false, preload: path.join(__dirname, 'preload.js') } });
  win.webContents.on('before-input-event', (e, i) => { if (i.type === 'keyDown' && i.key === 'F11') win.setFullScreen(!win.isFullScreen()); });
  win.webContents.setWindowOpenHandler(({ url }) => { require('electron').shell.openExternal(url); return { action: 'deny' }; });
  win.loadURL('http://127.0.0.1:' + port + '/index.html');
});
app.on('window-all-closed', () => app.quit());
