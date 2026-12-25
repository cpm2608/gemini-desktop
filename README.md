# Gemini Desktop

Cliente nativo ligero para Google Gemini en Linux, construido con **Python 3**, **GTK 4** y **WebKit 6.0**.

## Características

- **Ligero y nativo**: interfaz GTK 4 + WebKit 6.0 sin Electron.
- **Icono en la bandeja del sistema**: integración mediante `org.kde.StatusNotifierItem` y `com.canonical.dbusmenu`.
- **Atajos globales** (GNOME y KDE): registra `Super+C`, tecla Copilot (`XF86Assistant`) y `Shift+Super+F23` para abrir o enfocar la ventana.
- **Soporte multiventana**: selector de ventanas al activar la aplicación con múltiples instancias abiertas.
- **Arrastrar y soltar + pegado de imágenes**: soporte para arrastrar archivos y pegar imágenes desde el portapapeles directamente en el chat.
- **Persistencia y respaldo de sesión**: guarda los datos en `~/.local/share/gemini-native/`.
- **Opciones de energía y arranque**: toggles para bandeja del sistema, hibernación/liberación de memoria y arranque automático.
- **Compatibilidad Wayland / X11**: manejo de `XDG_ACTIVATION_TOKEN` / `DESKTOP_STARTUP_ID` al restaurar ventanas.

## Instalación (Debian / Ubuntu)

Descarga el paquete `gemini-desktop_5.6.8_all.deb` desde la sección de [Releases](https://github.com/cpm2608/gemini-desktop/releases) e instálalo con:

```bash
sudo apt install ./gemini-desktop_5.6.8_all.deb
```

### Dependencias

- `python3`
- `python3-gi`
- `gir1.2-gtk-4.0`
- `gir1.2-webkit-6.0`
- `bluez`
- `xdg-desktop-portal-gtk`

## Construir el paquete `.deb` desde el código fuente

```bash
./build-deb.sh
```

El archivo generado quedará en `dist/gemini-desktop_<versión>_all.deb`.

## Estructura del proyecto

```text
.
├── DEBIAN/
│   ├── control
│   └── postinst
├── usr/
│   ├── bin/gemini-desktop
│   └── share/
│       ├── applications/gemini-desktop.desktop
│       └── icons/hicolor/
│           ├── 512x512/apps/gemini-desktop.png
│           └── scalable/apps/gemini-desktop.svg
└── build-deb.sh
```
