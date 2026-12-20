const { app, BrowserWindow, dialog, shell } = require('electron');
const { spawn, execFileSync } = require('child_process');
const path = require('path');
const fs = require('fs');
const net = require('net');

let mainWindow = null;
let phpProc = null;

function findAdminlrPhp() {
  const candidates = [
    path.join(process.resourcesPath || '', 'adminlr.php'),
    path.join(__dirname, '..', 'adminlr.php'),
    path.join(__dirname, 'adminlr.php'),
  ];
  return candidates.find((p) => p && fs.existsSync(p)) || null;
}

function detectPhpBinary() {
  const isWin = process.platform === 'win32';
  const tryCmd = (cmd) => {
    try {
      execFileSync(cmd, ['-v'], { stdio: 'ignore' });
      return cmd;
    } catch {
      return null;
    }
  };

  if (tryCmd('php')) return 'php';

  const paths = isWin
    ? [
        'C:\\xampp\\php\\php.exe',
        'C:\\php\\php.exe',
        'C:\\tools\\php\\php.exe',
        'C:\\Program Files\\PHP\\php.exe',
      ]
    : [
        '/opt/homebrew/bin/php',
        '/usr/local/bin/php',
        '/usr/bin/php',
        '/Applications/XAMPP/xamppfiles/bin/php',
        '/opt/lampp/bin/php',
      ];

  for (const p of paths) {
    if (fs.existsSync(p) && tryCmd(p)) return p;
  }

  // Scan Laragon PHP folder on Windows
  if (isWin && fs.existsSync('C:\\laragon\\bin\\php')) {
    for (const dir of fs.readdirSync('C:\\laragon\\bin\\php')) {
      const exe = path.join('C:\\laragon\\bin\\php', dir, 'php.exe');
      if (fs.existsSync(exe) && tryCmd(exe)) return exe;
    }
  }
  return null;
}

function getFreePort(start = 18080) {
  return new Promise((resolve) => {
    const srv = net.createServer();
    srv.listen(start, '127.0.0.1', () => {
      const { port } = srv.address();
      srv.close(() => resolve(port));
    });
    srv.on('error', () => resolve(getFreePort(start + 1)));
  });
}

function installPhpHint() {
  if (process.platform === 'win32') return 'winget install --id PHP.PHP.8.3 -e';
  if (process.platform === 'darwin') return 'brew install php';
  return 'sudo apt install php-cli php-mysql php-pgsql php-sqlite3';
}

async function createWindow() {
  const adminlrPhp = findAdminlrPhp();
  if (!adminlrPhp) {
    dialog.showErrorBox('ADMINLR', 'File adminlr.php tidak ditemukan di paket aplikasi.');
    app.quit();
    return;
  }

  const phpBin = detectPhpBinary();
  if (!phpBin) {
    const cmd = installPhpHint();
    const res = await dialog.showMessageBox({
      type: 'warning',
      title: 'ADMINLR — PHP Belum Terdeteksi',
      message: 'ADMINLR membutuhkan PHP (dengan ekstensi PDO) untuk berjalan.',
      detail: `PHP belum ditemukan otomatis di komputer Anda.\n\nPerintah instalasi cepat:\n${cmd}\n\nSetelah PHP terpasang, buka kembali ADMINLR dan sistem akan menghubungkan semuanya otomatis.`,
      buttons: ['Buka Panduan Instalasi', 'Tutup'],
      defaultId: 0,
    });
    if (res.response === 0) {
      shell.openExternal('https://github.com/LAYRAGA-OFFICIAL/adminlr/blob/main/docs/INSTALLATION.md');
    }
    app.quit();
    return;
  }

  const port = await getFreePort(18080);
  phpProc = spawn(phpBin, ['-S', `127.0.0.1:${port}`, adminlrPhp], {
    stdio: 'ignore',
    windowsHide: true,
  });

  mainWindow = new BrowserWindow({
    width: 1280,
    height: 820,
    minWidth: 820,
    minHeight: 560,
    title: 'ADMINLR v1.0.0',
    backgroundColor: '#080607',
    autoHideMenuBar: true,
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false,
    },
  });

  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    shell.openExternal(url);
    return { action: 'deny' };
  });

  setTimeout(() => {
    mainWindow?.loadURL(`http://127.0.0.1:${port}`);
  }, 450);

  mainWindow.on('closed', () => {
    mainWindow = null;
  });
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
  if (phpProc) {
    phpProc.kill();
    phpProc = null;
  }
  if (process.platform !== 'darwin') app.quit();
});

app.on('before-quit', () => {
  if (phpProc) {
    phpProc.kill();
    phpProc = null;
  }
});
