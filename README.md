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
- **Actualizaciones desde GitHub**: opción de comprobación automática al iniciar, botón **Buscar actualizaciones** y descarga/instalación automática del paquete `.deb` o `.rpm` según la distribución.
- **Compatibilidad Wayland / X11**: manejo de `XDG_ACTIVATION_TOKEN` / `DESKTOP_STARTUP_ID` al restaurar ventanas.

## Instalación

Descarga el paquete correspondiente desde la sección de [Releases](https://github.com/cpm2608/gemini-desktop/releases):

### Debian / Ubuntu (`.deb`)

```bash
sudo apt install ./gemini-desktop_5.7.1_all.deb
```

### Fedora (`.rpm`)

```bash
sudo dnf install ./gemini-desktop-5.7.1-1.noarch.rpm
```

### Dependencias

- **Debian / Ubuntu**: `python3`, `python3-gi`, `gir1.2-gtk-4.0`, `gir1.2-webkit-6.0`, `bluez`, `xdg-desktop-portal-gtk`
- **Fedora**: `python3`, `python3-gobject`, `gtk4`, `webkitgtk6.0`, `bluez`, `xdg-desktop-portal-gtk`

## Construir los paquetes desde el código fuente

```bash
# Paquete Debian / Ubuntu
./build-deb.sh

# Paquete Fedora (requiere rpmbuild: 'rpm' en Debian/Ubuntu o 'rpm-build' en Fedora)
./build-rpm.sh
```

Los archivos generados quedarán en la carpeta `dist/`.

## Releases automáticos

Cada actualización en la rama `main` (o un tag `v*`) ejecuta el flujo de GitHub Actions [`.github/workflows/release.yml`](.github/workflows/release.yml), que:

1. Lee la versión desde `DEBIAN/control` (o del tag `v*`).
2. Construye el paquete `.deb` (Debian/Ubuntu) y el paquete `.rpm` (Fedora).
3. Crea o actualiza el Release en GitHub con ambos binarios adjuntos y notas generadas automáticamente.

> Para publicar una nueva versión, actualiza el campo `Version:` en `DEBIAN/control` y haz `push` a `main` (o crea un tag `vX.Y.Z`).

## Estructura del proyecto

```text
.
├── .github/workflows/
│   └── release.yml
├── DEBIAN/
│   ├── control
│   └── postinst
├── packaging/
│   └── gemini-desktop.spec
├── usr/
│   ├── bin/gemini-desktop
│   └── share/
│       ├── applications/com.local.GeminiDesktop.desktop
│       └── icons/hicolor/
│           ├── 512x512/apps/gemini-desktop.png
│           └── scalable/apps/gemini-desktop.svg
├── build-deb.sh
└── build-rpm.sh
```
