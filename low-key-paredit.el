;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(defvar paredit-mode-map)

(with-eval-after-load 'paredit
  ;; https://stackoverflow.com/questions/16605571/why-cant-i-change-paredit-keybindings

  ;; Paredit populates the keymap using a non-standard method. Because of that,
  ;; it's not enough to simply reset it to a new sparse keymap. We must first
  ;; remove the keymap from the alist...
  (ignore (assq-delete-all 'paredit-mode minor-mode-map-alist))

  ;; ... then we set it to a clear keymap ...
  (setq paredit-mode-map (make-sparse-keymap))

  ;; ... then we re-add it to the alist.
  (setq minor-mode-map-alist
        (append
         (list (append (list 'paredit-mode) paredit-mode-map))
         minor-mode-map-alist))

  ;; After all that, we can redefine the keys normally and they'll be picked up:
  (modekit-set-map-keys 'paredit-mode-map
    ;; "(" 'paredit-open-round
    ;; ")" 'paredit-close-round
    ;; "[" 'paredit-open-square
    ;; "]" 'paredit-close-square
    ;; "{" 'paredit-open-curly
    ;; "}" 'paredit-close-curly
    ;; "\"" 'paredit-doublequote

    "C-q" 'paredit-forward-delete
    "C-w" 'paredit-backward-kill-word
    "<backspace>" 'paredit-backward-delete
    "RET" 'paredit-newline

    "M-s" 'paredit-wrap-sexp
    "M-S" 'paredit-splice-sexp

    "M-r" 'paredit-raise-sexp

    "M-d" 'paredit-kill

    "M-h" 'paredit-backward
    "M-H" 'paredit-backward-up

    "M-j" 'paredit-forward-down

    "M-l" 'paredit-forward
    "M-L" 'paredit-forward-up

    "M-k" 'paredit-backward-down

    "M-t" 'paredit-split-sexp
    "M-p" 'paredit-join-sexps

    "M-<left>" 'paredit-forward-barf-sexp
    "M-<right>" 'paredit-forward-slurp-sexp)

  (modekite-ensure-minor-mode-map 'paredit-mode))

(provide 'low-key-paredit)
