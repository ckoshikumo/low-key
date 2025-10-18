;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(with-eval-after-load 'icomplete
  (modekit-set-map-keys 'icomplete-minibuffer-map
    "C-j" 'icomplete-forward-completions
    "C-k" 'icomplete-backward-completions))

(provide 'low-key-icomplete)
