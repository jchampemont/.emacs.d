;; Disable native package
(setq package-enable-at-startup nil)

;; Ignore native compilation warnings
(setq native-comp-async-report-warnings-errors nil)

;; Bootstrap straight.el
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
	(url-retrieve-synchronously
	 "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
	 'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; use-package via straight.el
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)


;; Configure path
(use-package exec-path-from-shell
  :ensure t
  :config
  (setq exec-path-from-shell-variables '("PATH" "GNUPGHOME" "SSH_AUTH_SOCK"))
  (exec-path-from-shell-initialize))

;; Load Org
(straight-use-package 'org)

;; Load literate configuration
(org-babel-load-file (expand-file-name "README.org" user-emacs-directory))

