;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(with-eval-after-load 'multiple-cursors
  (modekit-set-minor-mode-normal-keys 'multiple-cursors-mode 'mc/keymap
    "M-k" 'mc/mmlte--up
    "M-j" 'mc/unmark-previous-like-this

    "C-k" 'mc/unmark-next-like-this
    "C-j" 'mc/mmlte--down

    "C-h" 'mc/mmlte--left
    "C-l" 'mc/mmlte--right
    "M-l" 'mc/skip-to-previous-like-this
    "M-h" 'mc/skip-to-next-like-this

    "C-s" 'phi-search
    "C-r" 'phi-search-backward)

  (add-hook 'multiple-cursors-mode-hook #'modekit--setup-maps))

(provide 'low-key-multiple-cursors)
