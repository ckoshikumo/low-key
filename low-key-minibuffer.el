;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(with-eval-after-load 'modekit
  (modekit-set-map-keys 'minibuffer-local-map
    "C-j" 'next-line-or-history-element
    "C-k" 'previous-line-or-history-element)

  (modekit-set-map-keys 'minibuffer-local-completion-map
    "C-j" 'next-line-or-history-element
    "C-k" 'previous-line-or-history-element
    "SPC" 'self-insert-command))

(provide 'low-key-minibuffer)
