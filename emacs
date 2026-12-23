;; -*- lexical-binding: t; -*-

;; # Idioma
(set-language-environment "Spanish")

;; # Ocultar la barra
(menu-bar-mode -1)

;; # Gestor de paquetes y repositorios
(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

;; # Tema Catppuccin (sabor Latte)
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'latte)
  (load-theme 'catppuccin :no-confirm))

;; # Resaltado de línea actual (tono suave estilo Latte)
(global-hl-line-mode 1)
(with-eval-after-load 'catppuccin-theme
  ;; #eff1f5 es Base en Latte; si en CLI se funde con el fondo, prueba #e6e9ef (Mantle)
  (set-face-attribute 'hl-line nil :background "#eff1f5" :extend t))

;; # Paréntesis y sintaxis
(electric-pair-mode 1)
(show-paren-mode 1)
(setq show-paren-delay 0)

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;; # Dependencias del dashboard
(use-package page-break-lines
  :hook (dashboard-mode . page-break-lines-mode))

(use-package nerd-icons
  :custom
  (nerd-icons-font-family "Hack Nerd Font"))

;; # Dashboard de inicio (con arte 256-color XTerm de GNU)
(require 'ansi-color)

(defun my/dashboard-apply-xterm-ansi ()
  "Aplica secuencias ANSI de 256 colores y centra el banner en el dashboard."
  (when-let* ((buf (get-buffer (if (boundp 'dashboard-buffer-name)
                                   dashboard-buffer-name
                                 "*dashboard*"))))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        ;; 1. Convierte códigos ANSI a colores reales
        (ansi-color-apply-on-region (point-min) (point-max))
        ;; 2. Calcula el margen para centrar un arte de ~72 columnas
        (let* ((banner-width 72)
               (pad (max 0 (/ (- (window-body-width) banner-width) 2)))
               (spaces (make-string pad ?\s)))
          (when (> pad 0)
            (save-excursion
              (goto-char (point-min))
              ;; Aplica el margen solo mientras no lleguemos al título
              (while (and (not (eobp))
                          (not (looking-at-p ".*Bienvenido a GNU Emacs")))
                (unless (looking-at-p "^$")
                  (insert spaces))
                (forward-line 1)))))))))

(use-package dashboard
  :config
  (dashboard-setup-startup-hook)
  :custom
  (dashboard-display-icons-p t)
  (dashboard-icon-type 'nerd-icons)
  (dashboard-set-heading-icons t)
  (dashboard-set-file-icons t)
  ;; Desactivado para no descuadrar secuencias ANSI ni líneas largas
  (dashboard-center-content nil)

  ;; Arte 256-color XTerm descargado de https://www.gnu.org/graphics/agnuheadterm-xterm.txt
  (dashboard-startup-banner (expand-file-name "agnuheadterm-xterm.txt" user-emacs-directory))

  (dashboard-banner-logo-title "Bienvenido a GNU Emacs")
  (dashboard-set-init-info t)

  (dashboard-items '((recents . 10)
                     (bookmarks . 5)
                     (projects . 5)))

  (dashboard-set-footer t)
  (dashboard-footer-messages
   '("¡Feliz hacking!"
     "Emacs: el editor extensible y autodocumentado."
     "Bienvenido a tu configuración personal.")))

;; # Forzar el refresco del dashboard tras el arranque y pintar/centrar ANSI
;;    (soluciona el buffer vacío en modo terminal)
(add-hook 'after-init-hook
          (lambda ()
            (dashboard-refresh-buffer)
            (my/dashboard-apply-xterm-ansi)))

;; # LSP Mode (cliente LSP) y servidor clangd
(use-package lsp-mode
  :init
  (setq lsp-clients-clangd-executable "/usr/bin/clangd")
  :hook (c-mode . lsp-deferred)
  :commands (lsp lsp-deferred)
  :config
  (setq lsp-idle-delay 0.5)
  (setq lsp-enable-snippet t)
  (setq lsp-diagnostics-provider :flycheck))

;; # Interfaz de usuario de LSP (lsp-ui)
(use-package lsp-ui
  :hook (lsp-mode . lsp-ui-mode)
  :config
  (setq lsp-ui-doc-enable t)
  (setq lsp-ui-sideline-enable t)
  (setq lsp-ui-sideline-show-diagnostics t))

;; # Motor de autocompletado (company-mode)
(use-package company
  :hook (lsp-mode . company-mode)
  :config
  (setq company-minimum-prefix-length 1)
  (setq company-idle-delay 0.1))

;; # Diagnósticos (Flycheck)
(use-package flycheck
  :init
  (add-hook 'after-init-hook #'global-flycheck-mode)
  :config
  (setq flycheck-check-syntax-automatically '(save mode-enabled)))

;; # Configuración específica para C
(add-to-list 'auto-mode-alist '("\\.c\\'" . c-mode))
(add-to-list 'auto-mode-alist '("\\.h\\'" . c-mode))

(add-hook 'c-mode-hook
          (lambda ()
            (setq c-default-style "linux")
            (setq c-basic-offset 4)))

;; # Otras utilidades
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'shell-mode-hook 'ansi-color-for-comint-mode-on)

(provide '.emacs)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(catppuccin-theme company dashboard flycheck lsp-ui nerd-icons
		      page-break-lines rainbow-delimiters)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
