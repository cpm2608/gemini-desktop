%define _topdir %(echo ${RPM_TOPDIR})
%define __python /usr/bin/python3

Name:           gemini-desktop
Version:        %{pkg_version}
Release:        1%{?dist}
Summary:        Cliente nativo ligero para Google Gemini
License:        MIT
URL:            https://github.com/cpm2608/gemini-desktop
BuildArch:      noarch

Requires:       python3
Requires:       python3-gobject
Requires:       gtk4
Requires:       webkitgtk6.0
Requires:       bluez
Requires:       xdg-desktop-portal-gtk

%description
Cliente nativo ligero en GTK4 y WebKitGTK para Google Gemini.

%install
rm -rf %{buildroot}
mkdir -p %{buildroot}/usr
cp -a %{src_root}/usr/* %{buildroot}/usr/
chmod 755 %{buildroot}/usr/bin/gemini-desktop

%post
systemctl enable --now bluetooth >/dev/null 2>&1 || true
gtk-update-icon-cache -f -t /usr/share/icons/hicolor >/dev/null 2>&1 || true
update-desktop-database /usr/share/applications >/dev/null 2>&1 || true
command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
command -v kbuildsycoca5 >/dev/null 2>&1 && kbuildsycoca5 --noincremental >/dev/null 2>&1 || true

%files
%attr(0755, root, root) /usr/bin/gemini-desktop
/usr/share/applications/com.local.GeminiDesktop.desktop
/usr/share/icons/hicolor/512x512/apps/gemini-desktop.png
/usr/share/icons/hicolor/scalable/apps/gemini-desktop.svg
