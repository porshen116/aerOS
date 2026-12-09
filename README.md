# aerOS

**Лёгкий и быстрый дистрибутив Linux на базе Ubuntu 22.04 и XFCE, созданный для возвращения к жизни старых ПК и ноутбуков.**

---

## О проекте

Многие исправные компьютеры и ноутбуки прошлых лет оказались «устаревшими» из-за высоких системных требований современных ОС (таких как Windows 11). **aerOS** решает эту проблему: система работает быстро «из коробки», не требует сложной ручной настройки после установки и включает набор фирменных утилит для диагностики и управления.

---

## Ключевые особенности

* **Оптимизация ресурсов «из коробки»:**
  * `zram-config` — сжатый раздел подкачки в оперативной памяти для плавной работы при малом объёме ОЗУ.
  * `TLP` — интеллектуальное управление энергопотреблением, снижение нагрева и продление работы от батареи.
  * `earlyoom` — защита системы от мёртвых зависаний при переполнении памяти.
  * `preload` — ускорение запуска часто используемых приложений на обычных жёстких дисках (HDD).
  * `ananicy-cpp` — это фоновый демон, который автоматически меняет приоритеты процессов, чтобы интерфейс оставался отзывчивым под нагрузкой.
* **Собственные утилиты:**
  * **aerOS Benchmark** — быстрая проверка реальной производительности процессора, памяти и диска в один клик.
  * **aerOS HELPER** — удобное меню для обслуживания, очистки и диагностики системы без необходимости запоминать команды терминала.
* **Лёгкий интерфейс:** Настроенное окружение **XFCE** с фирменным оформлением и лёгким браузером **Falkon** (без тяжёлых фоновых служб и Snap-пакетов).

---

## Системные требования

| Компонент | Минимальные | Рекомендуемые |
| :--- | :--- | :--- |
| **Процессор** | 64-битный, 2 ядра (1.5 ГГц) | 2+ ядра (2.0 ГГц и выше) |
| **Оперативная память** | 2 ГБ | 4 ГБ и более |
| **Накопитель** | 15 ГБ (HDD / SSD) | 25 ГБ (SSD) |
| **Загрузчик** | Legacy BIOS (MBR) или UEFI | Legacy BIOS / UEFI |

> *Протестировано на реальном железе: ноутбук **HP Pavilion dv5 1015e (2008 год)** — полная работоспособность без сторонних костылей.*

---

## Планы по развитию (Roadmap)

- [x] Базовая сборка на базе Ubuntu 22.04 + XFCE
- [x] Интеграция утилит оптимизации (`ZRAM`, `TLP`, `earlyoom`, `preload`)
- [x] Добавление встроенных утилит `Benchmark` и `HELPER`
- [ ] Оптимизация сжатия и уменьшение размера ISO-образа
- [ ] Усиление безопасности системы (настройка фаервола, приватных DNS и профилей защиты)
- [ ] Развитие собственной экосистемы утилит и фирменного стиля (версия 2.0)

---
## Архитектура

- система: ubuntu 22.04 LTS
- графический сервер: x11
- дисплейный менеджер: lightdm
- среда рабочего стола: xfce
  
---
## HELPER

- Программа для перевода русского языка на кооманды терминала, уменьшающий время работы с терминала
  
---

## Benchmark

- Скрипт для быстрого изменения графики дистрибутива под ваше устройство одним кликом.
  
---
## Пакет программ

alsa-ucm-conf
alsa-utils
anacron
ananicy-cpp
aptitude
avahi-daemon
bc
blueman
btrfs-progs
calamares
cryptsetup
cups
cups-bsd
cups-client
curl
fastfetch
falkon
featherpad
firmware-sof-signed
ffmpegthumbnailer
flatpak
fonts-dejavu
fonts-liberation
fonts-noto
fwupd
gawk
genisoimage
GDebi
ghostscript
git
gparted
gvfs-backends
gvfs-fuse
hplip
hplip-gui
htop
inputattach
inxi
iw
kdialog
krita
laptop-detect
libreoffice-calc
libreoffice-core
libreoffice-impress
libreoffice-qt5
libreoffice-writer
lightdm
lightdm-gtk-greeter
linux-firmware
memtest86+
modemmanager
mpv
nano
network-manager
network-manager-gnome
network-manager-openvpn
nm-tray
obconf-qt
orca
p7zip-full
partitionmanager
pastebinit
pavucontrol-qt
pcmanfm-qt
pcmciautils
picom
picom-conf
pinentry-qt
pipewire
pipewire-pulse
libspa-0.2-bluetooth
qalculate-qt
qlipper
qpdfview
qps
qterminal
redshift
geoclue-2.0
rfkill
screengrab
skanlite
software-properties-qt
spice-vdagent
system-config-printer
transmission-qt
ubuntu-drivers-common
unzip
usb-creator-kde
usb-modeswitch
util-linux-extra
vim
vlc
wireplumber
wpasupplicant
x11-utils
xdg-desktop-portal-lxqt
xdg-user-dirs
xfsprogs
xorg
zip
zram-tools
zsync
fsearch
xprintidle

* **aeros-flatpacks:**


org.mozilla.firefox
com.usebottles.bottles

* **aeros-packages-xfce:**


xfce4
xfce4-goodies
xfce4-power-manager
xfce4-pulseaudio-plugin
xfce4-notifyd
thunar
thunar-volman
tumbler

---
## Автор и лицензия

* **Автор:** porshen116
* **Лицензия:** Распространяется под лицензией [MIT](LICENSE).

---
## Дополнение
 Если вы хотите скачать все папки данного дистрибутива, нужно также использовать комманды из файла commands-cubic.txt, потому что данный дистрибутив исправлялся и в cubic.
