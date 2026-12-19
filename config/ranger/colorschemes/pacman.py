from ranger.gui.colorscheme import ColorScheme
from ranger.gui.color import (
    default,
    normal,
    bold,
    reverse,
    underline,
)

# Paleta aproximada a Tokyo Night (eww.css) en índices de 256 colores:
# #1a1b26 -> 234 (fondo oscuro)
# #24283b -> 236 (superficie / píldora)
# #414868 -> 60  (bordes / inactivo)
# #c0caf5 -> 189 (texto principal)
# #7aa2f7 -> 75  (azul / acento principal)
# #bb9af7 -> 141 (morado / hover y acento secundario)
# #9ece6a -> 114 (verde / CPU / ejecutables)
# #e0af68 -> 221 (amarillo / disco / etiquetas)
# #f7768e -> 203 (rojo-coral / volumen / errores)
# #7dcfff -> 117 (cian / red / enlaces)

BG_DARK = 234
BG_SURFACE = 236
FG_TEXT = 189
MUTED = 60

BLUE = 75
PURPLE = 141
GREEN = 114
YELLOW = 221
RED = 203
CYAN = 117


def _safe_flag(name):
    try:
        from ranger.gui import color as _color
        return getattr(_color, name, 0)
    except Exception:
        return 0


BOLD = bold or _safe_flag("bold")
REVERSE = reverse or _safe_flag("reverse")
UNDERLINE = underline or _safe_flag("underline")


class Pacman(ColorScheme):
    progress_bar_color = BLUE

    def use(self, context):
        fg, bg, attr = FG_TEXT, default, normal

        if context.reset:
            return default, default, normal

        elif context.in_browser:
            if context.directory:
                fg = BLUE
                attr |= BOLD
            elif context.executable and not any((
                context.directory,
                context.socket,
                context.fifo,
                context.device,
            )):
                fg = GREEN
                attr |= BOLD
            elif context.media:
                fg = PURPLE if context.image else CYAN
            elif context.container:
                fg = RED
                attr |= BOLD
            elif context.link:
                fg = CYAN if context.good else RED

            if context.socket or context.fifo or context.device:
                fg = YELLOW
                attr |= BOLD

            if context.empty or context.error:
                bg = RED
                fg = BG_DARK

            if context.border:
                fg = MUTED

            if context.inactive_pane:
                fg = MUTED
                bg = default

            if context.tag_marker and not context.selected:
                fg = YELLOW
                attr |= BOLD

            if context.badinfo:
                bg = PURPLE
                fg = BG_DARK

            if context.selected:
                bg = BG_SURFACE
                fg = PURPLE
                attr |= BOLD

        elif context.in_titlebar:
            attr |= BOLD
            if context.hostname:
                fg = RED if context.bad else GREEN
            elif context.directory:
                fg = BLUE
            elif context.tab:
                fg = PURPLE if context.good else MUTED
            elif context.link:
                fg = CYAN
            else:
                fg = FG_TEXT

        elif context.in_statusbar:
            if context.permissions:
                fg = CYAN if context.good else RED
            if context.marked:
                bg = BG_SURFACE
                fg = YELLOW
                attr |= BOLD
            if context.message:
                fg = GREEN if not context.error else RED
                attr |= BOLD
            if context.vcsinfo:
                fg = BLUE
                attr |= BOLD
            if context.vcscommit:
                fg = YELLOW
            if context.vcsremote:
                fg = PURPLE

        if context.text:
            if context.highlight:
                bg = BG_SURFACE
                fg = YELLOW
                attr |= REVERSE

        if context.in_taskview:
            if context.title:
                fg = BLUE
                attr |= BOLD
            if context.selected:
                bg = BG_SURFACE
                fg = PURPLE
                attr |= REVERSE

        return fg, bg, attr
