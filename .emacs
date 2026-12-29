;; -*- lexical-binding: t; -*-

;; Idioma
(set-language-environment "Spanish")

;; Codificación UTF para escribir archivos
(prefer-coding-system 'utf-8)

;; Codificación UTF-8 para nombres de archivo
(setq file-name-coding-system 'utf-8)

;; Ocultar la barra de menú
(menu-bar-mode -1)

;; Gestor de paquetes y repositorios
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

;; Tema Catppuccin (Latte)
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'latte)
  (load-theme 'catppuccin :no-confirm))

;; Resaltado de línea actual
(global-hl-line-mode 1)
(with-eval-after-load 'catppuccin-theme
  (set-face-attribute 'hl-line nil :background "#eff1f5" :extend t))

;; Paréntesis y sintaxis
(electric-pair-mode 1)
(show-paren-mode 1)
(setq show-paren-delay 0)

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;; Resaltado de bloque y llaves emparejadas (C y C#)
(use-package hl-block-mode
  :commands (hl-block-mode)
  :config
  (setq hl-block-bracket "{")
  (setq hl-block-single-level t)
  (setq hl-block-style 'bracket)
  (setq hl-block-delay 0.1)
  :hook ((c-mode csharp-mode csharp-ts-mode) . hl-block-mode))

;; Dependencias del dashboard
(use-package page-break-lines
  :hook (dashboard-mode . page-break-lines-mode))

(use-package nerd-icons
  :custom
  (nerd-icons-font-family "Hack Nerd Font"))

;; Dashboard de inicio
(require 'ansi-color)

(defun my/dashboard-apply-xterm-ansi ()
  "Aplica secuencias ANSI de 256 colores y centra el banner en el dashboard."
  (when-let* ((buf (get-buffer (if (boundp 'dashboard-buffer-name)
                                   dashboard-buffer-name
                                 "*dashboard*"))))
    (with-current-buffer buf
      (let ((inhibit-read-only t))
        (ansi-color-apply-on-region (point-min) (point-max))
        (let* ((banner-width 72)
               (pad (max 0 (/ (- (window-body-width) banner-width) 2)))
               (spaces (make-string pad ?\s)))
          (when (> pad 0)
            (save-excursion
              (goto-char (point-min))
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
  (dashboard-center-content nil)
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

(add-hook 'after-init-hook
          (lambda ()
            (dashboard-refresh-buffer)
            (my/dashboard-apply-xterm-ansi)))

;; Diagnósticos (Flycheck) -- cargado antes de lsp-mode
(use-package flycheck
  :init
  (add-hook 'after-init-hook #'global-flycheck-mode)
  :config
  (setq flycheck-check-syntax-automatically '(save mode-enabled)))

;; LSP Mode (cliente LSP) y servidores
(use-package lsp-mode
  :init
  (setq lsp-clients-clangd-executable "/usr/bin/clangd")
  ;; Usar el binario csharp-ls del PATH, no como 'dotnet tool'
  (setq lsp-csharp-csharpls-use-dotnet-tool nil)
  :hook (c-mode . lsp-deferred)
  :commands (lsp lsp-deferred)
  :config
  ;; Mapear csharp-ts-mode al lenguaje csharp de LSP
  (add-to-list 'lsp-language-id-configuration '(csharp-ts-mode . "csharp"))
  (setq lsp-idle-delay 0.5)
  ;; Desactivar autocompletado y popups automáticos de LSP
  (setq lsp-completion-enable nil)
  (setq lsp-enable-snippet nil)
  (setq lsp-signature-auto-activate nil)
  (setq lsp-eldoc-enable-hover nil)
  ;; Diagnósticos mediante Flycheck
  (setq lsp-diagnostics-provider :flycheck))

;; Interfaz de usuario de LSP (lsp-ui) sin menús flotantes
(use-package lsp-ui
  :hook (lsp-mode . lsp-ui-mode)
  :config
  (setq lsp-ui-doc-enable nil)
  (setq lsp-ui-sideline-enable nil))

;; Configuración para C
(add-to-list 'auto-mode-alist '("\\.c\\'" . c-mode))
(add-to-list 'auto-mode-alist '("\\.h\\'" . c-mode))

(add-hook 'c-mode-hook
          (lambda ()
            (setq c-default-style "linux")
            (setq c-basic-offset 4)))

;; Configuración específica para C#
(setq treesit-language-source-alist
      '((c-sharp "https://github.com/tree-sitter/tree-sitter-c-sharp"
                 :commit "362a8a41b265056592a0c3771664a21d23a71392")))
(setq treesit-font-lock-level 4)
(add-to-list 'major-mode-remap-alist '(csharp-mode . csharp-ts-mode))
(add-to-list 'auto-mode-alist '("\\.cs\\'" . csharp-mode))

;; Indentación para C# (4 espacios, sin tabuladores)
(defun my/csharp-mode-setup ()
  (setq indent-tabs-mode nil)
  (setq c-basic-offset 4))

(add-hook 'csharp-mode-hook #'my/csharp-mode-setup)
(add-hook 'csharp-ts-mode-hook #'my/csharp-mode-setup)

;; Inicio condicional de LSP para C# (solo si hay .csproj o .sln)
(defun my/find-dotnet-project-root (&optional dir)
  "Devuelve el directorio del proyecto .NET (.csproj o .sln) más cercano, o nil."
  (let ((dir (expand-file-name (or dir default-directory))))
    (catch 'found
      (while t
        (when (directory-files dir nil "\\`[^#].*\\.\\(?:csproj\\|sln\\)\\'" t)
          (throw 'found dir))
        (let ((parent (file-name-directory (directory-file-name dir))))
          (if (equal parent dir)
              (throw 'found nil)
            (setq dir parent)))))))

(defun my/csharp-lsp-maybe-start ()
  "Inicia lsp-deferred solo si el archivo pertenece a un proyecto .NET."
  (when (my/find-dotnet-project-root)
    (lsp-deferred)))

(add-hook 'csharp-mode-hook #'my/csharp-lsp-maybe-start)
(add-hook 'csharp-ts-mode-hook #'my/csharp-lsp-maybe-start)

;; Otras utilidades
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'shell-mode-hook 'ansi-color-for-comint-mode-on)

(provide '.emacs)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 '(package-selected-packages
   '(catppuccin-theme dashboard flycheck hl-block-mode lsp-mode lsp-ui
                      nerd-icons page-break-lines rainbow-delimiters)))

(custom-set-faces)
