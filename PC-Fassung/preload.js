// Gibt dem Spiel Bescheid: PC-Fassung (Windows)
const { contextBridge } = require('electron');
contextBridge.exposeInMainWorld('SC_DESKTOP', { pc: true });
