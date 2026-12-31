# Capturas

## Monitor 1 (eDP-1)
<img width="1920" height="1080" alt="captura-20261220-175251" src="https://github.com/user-attachments/assets/ed9addf1-dfee-452a-a259-345025725d3c" />

## Monitor 2 (HDMI-A-1)
<img width="1920" height="1080" alt="captura-20261230-203748" src="https://github.com/user-attachments/assets/22f1b334-11fd-4e61-869c-56b1faefabb0" />

## GNU Emacs (CLI)
<img width="1920" height="1080" alt="captura-20261230-203811" src="https://github.com/user-attachments/assets/0b39b085-0671-4714-91f5-644079220a7d" />

## Software usado en mi Computadora

| Descripción | Software |
|---|---|
| Protocolo de servidor gráfico | Wayland |
| Compositor Wayland | River |
| Gestor de ventanas | rrwm |
| Gestor de red | iwd |
| Audio | pipewire, pipewire-pulse, wireplumber |
| Brillo | acpilight |
| Bluetooth | bluez, bluez-utils |
| Barra de estado | eww |
| Fuente para iconos | Hack Nerd Font |
| Lanzador de aplicaciones | wofi |
| Notificaciones | mako, libnotify |
| Terminal | kitty |
| Shell | zsh |
| Prompt | Starship |
| Administrador de archivos | ranger, nautilus |
| Capturas de pantalla | wayshot, slurp, wl-clipboard |
| Montaje de USB | udisks2, python |
| Utilidades para scripts | jq |
| Editor de código | GNU Emacs |
| Navegador | Icecat |

## Paquetes Necesarios para usar mi Configuración de Emacs

Dependencias en Arch Linux:

```bash
sudo pacman -S git clang base-devel
```

Dependencias en Kali Linux:

```bash
sudo apt install git llvm-defaults build-essential
```

Para que funcione el archivo de configuración de Emacs (".emacs") se deben instalar los siguientes paquetes:

> [!NOTE]
> Para compilar la gramática de C# se necesita tener "git" y un compilador de C ("gcc" o "clang") instalados en el sistema.

1. Instalar la gramática de C#:
   ```text
   M-x treesit-install-language-grammar
   ```

2. Instalar dotnet:

   a. Descargar el script de instalación oficial de dotnet:
      ```bash
      wget https://dot.net/v1/dotnet-install.sh -O dotnet-install.sh
      ```
   b. Dar permiso de ejecución al script descargado:
      ```bash
      chmod +x dotnet-install.sh
      ```
   c. Instalar la versión más reciente del SDK:
      ```bash
      ./dotnet-install.sh --version latest
      ```
   d. Editar el archivo "~/.zshrc" para añadir las siguientes rutas al PATH:
      ```bash
      export DOTNET_ROOT="$HOME/.dotnet"
      export PATH="$PATH:$DOTNET_ROOT:$DOTNET_ROOT/tools"
      ```

   Fuente: https://learn.microsoft.com/en-us/dotnet/core/install/linux-scripted-manual#scripted-install
   
3. Instalar "csharp-ls":
   ```bash
   dotnet tool install -g csharp-ls
   ```

4. Instalar la fuente "Hack Nerd Font".

## Notas de Portabilidad

1. En "rrwm.toml", yo uso `variant = "intl"` (Estados Unidos - Internacional).

2. En "rrwm.toml", cambia los valores de las siguientes variables según tus monitores: `mode = "1920x1080@60.000"`, `position={ x="1920", y="0" }`, y `position={ x="0", y="0" }`.

3. En "eww.yuck" cambia los nombres de los monitores por los que uses.

4. El script "eww/scripts/etiquetas.sh" compara los colores #bd93f9 y #6C7086, que DEBEN coincidir con los valores de las variables "focused_style" y "occupied_style" de la sección "[waybar]" en "rrwm.toml".

5. El script "captura-area.sh" y "captura-monitor.sh" guardan las capturas de pantalla en "$HOME/Imágenes/Capturas".

6. El script "eww/scripts/bateria.sh" lee "/sys/class/power_supply/BAT*". En una computadora sin batería devolverá 0.

7. El archivo de configuración de Emacs (".emacs") llama al archivo "agnuheadterm-xterm.txt" en el directorio ".emacs.d".

> [!WARNING]
> Si los colores #bd93f9 y #6C7086 no coinciden con los valores de "focused_style" y "occupied_style" en "rrwm.toml", las etiquetas del script no funcionarán correctamente.

## Créditos y Agradecimientos

### Inspiración para la Barra de Estado (eww)

El diseño conceptual y la estética de mi barra de estado, implementada con eww, están inspirados en el tema "Emilia" del repositorio de dotfiles de gh0stzk.

*   **Repositorio:** [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles)

Es importante señalar que **no he copiado código** de dicho repositorio. Toda la implementación de eww (archivos ".yuck', ".scss" y scripts) es de mi propia autoría, aunque el resultado visual y la organización de los módulos sigan la línea del tema antes mencionado.
