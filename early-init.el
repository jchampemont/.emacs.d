;; Disable package.el upfront
(setq package-enable-at-startup nil)
(setq package-quickstart nil)

;; Prevent useless startup stuff
(setq inhibit-startup-message t
      inhibit-startup-echo-area-message t
      inhibit-default-init t)

;; Disable custom files
(setq custom-file (make-temp-file "emacs-custom-"))

;; Remove useless decorations
(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(tooltip-mode -1)

;; Configure path
(use-package exec-path-from-shell
  :if (memq window-system '(mac ns x))
  :config
  (exec-path-from-shell-initialize))
