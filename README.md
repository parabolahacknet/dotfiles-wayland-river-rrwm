# Capturas

## Monitor 1 (eDP-1)

<img width="100%" alt="captura-20261220-175251" src="https://github.com/user-attachments/assets/ed9addf1-dfee-452a-a259-345025725d3c" />

## Monitor 2 (HDMI-A-1)

<img width="100%" alt="captura-20261226-112210" src="https://github.com/user-attachments/assets/721ad403-bf80-435b-9759-9e9758ad1731" />

## GNU Emacs (CLI)

<img width="100%" alt="captura-20261222-233134" src="https://github.com/user-attachments/assets/a2073ac8-860d-4f03-b95f-dcc01de91ca4" />

---

## Software usado en mi Computadora

| Descripción | Software |
| :--- | :--- |
| Protocolo de servidor gráfico | `"Wayland"` |
| Compositor Wayland | `"River"` |
| Gestor de ventanas | `"rrwm"` |
| Gestor de red | `"iwd"` |
| Audio | `"pipewire"`, `"pipewire-pulse"`, `"wireplumber"` |
| Brillo | `"acpilight"` |
| Bluetooth | `"bluez"`, `"bluez-utils"` |
| Barra de estado | `"eww"` |
| Fuente para iconos | `"Hack Nerd Font"` |
| Lanzador de aplicaciones | `"wofi"` |
| Notificaciones | `"mako"`, `"libnotify"` |
| Terminal | `"kitty"` |
| Shell | `"zsh"` |
| Prompt | `"Starship"` |
| Administrador de archivos | `"ranger"`, `"nautilus"` |
| Capturas de pantalla | `"wayshot"`, `"slurp"`, `"wl-clipboard"` |
| Montaje de USB | `"udisks2"`, `"python"` |
| Utilidades para scripts | `"jq"` |
| Editor de código | `"GNU Emacs"` |
| Navegador | `"Icecat"` |

---

## Paquetes Necesarios para usar mi Configuración de Emacs

### Dependencias en Arch Linux

```bash
sudo pacman -S "git" "clang" "base-devel"
```

### Dependencias en Kali Linux

```bash
sudo apt install "git" "llvm-defaults" "build-essential"
```

Para que funcione el archivo de configuración de Emacs (`".emacs"`) se deben instalar los siguientes paquetes:

1. **Instalar la gramática de C#**:

   ```text
   M-x treesit-install-language-grammar
   ```

> [!NOTE]
> > Es necesario tener `"git"` y un compilador de C (`"gcc"` o `"clang"`).

2. **Instalar .NET SDK**:

   ```bash
   # Descargar el script
   wget https://dot.net/v1/dotnet-install.sh -O dotnet-install.sh

   # Dar permiso de ejecución al script antes descargado
   chmod +x dotnet-install.sh

   # Instalar la versión más reciente del SDK
   ./dotnet-install.sh --version latest

   # Añadir al PATH (añádelo a ~/.zshrc)
   export DOTNET_ROOT="$HOME/.dotnet"
   export PATH="$PATH:$DOTNET_ROOT:$DOTNET_ROOT/tools"
   ```

   Fuente: [Install .NET on Linux (scripted/manual)](https://learn.microsoft.com/en-us/dotnet/core/install/linux-scripted-manual#scripted-install)

3. **Instalar `"csharp-ls"`**:

   ```bash
   dotnet tool install -g "csharp-ls"
   ```

4. **Instalar la fuente `"Hack Nerd Font"`**.

---

## Notas de Portabilidad

1. En `"rrwm.toml"`, yo uso `variant = "intl"` (Estados Unidos - Internacional).

2. En `"rrwm.toml"`, cambia los valores de las siguientes variables según tus monitores: `mode = "1920x1080@60.000"`, `position={ x="1920", y="0" }` y `position={ x="0", y="0" }`.

3. En `"eww.yuck"` cambia los nombres de los monitores por los que uses.

4. El script `"eww/scripts/etiquetas.sh"` compara los colores `"#bd93f9"` y `"#6C7086"`, que **DEBEN** coincidir con los valores de las variables `"focused_style"` y `"occupied_style"` de la sección `"[waybar]"` en `"rrwm.toml"`.

5. El script `"captura-area.sh"` y `"captura-monitor.sh"` guardan las capturas de pantalla en `"$HOME/Imágenes/Capturas"`.

6. El script `"eww/scripts/bateria.sh"` lee `"/sys/class/power_supply/BAT*"`. En una computadora sin batería devolverá `0`.

7. El archivo de configuración de Emacs (`".emacs"`) llama al archivo `"agnuheadterm-xterm.txt"` en el directorio `".emacs.d"`.

> [!WARNING]
> Si los colores `"#bd93f9"` y `"#6C7086"` no coinciden con los valores de `"focused_style"` y `"occupied_style"` en `"rrwm.toml"`, las etiquetas del script no funcionarán correctamente.
