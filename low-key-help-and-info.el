;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(defvar low-key-base-navmap
  '("q" 'quit-window
    "g" 'revert-buffer
    "l" 'forward-char
    "h" 'backward-char
    "L" '_goto-eol
    "H" '_goto-bol
    "j" 'next-line
    "k" 'previous-line))

(with-eval-after-load 'help
  (apply #'modekit-set-major-mode-normal-keys 'help-mode low-key-base-navmap)
  (modekit-set-major-mode-normal-keys 'help-mode
    "M-l" 'help-go-forward
    "M-h" 'help-go-back
    "s" 'help-view-source))

(with-eval-after-load 'Info-mode
  (apply #'modekit-set-major-mode-normal-keys 'Info-mode low-key-base-navmap)
  (modekit-set-major-mode-normal-keys 'Info-mode
    ;; "I" 'Info-up

    "<" 'Info-top-node
    ">" 'Info-final-node

    '("J" "M-j" "M-J") 'Info-next
    '("K" "M-k" "M-K") 'Info-prev

    '("L" "M-l" "M-L") 'Info-forward-node
    '("H" "M-h" "M-H") 'Info-backward-node

    "s" 'help-view-source
    "<RET>" 'Info-follow-nearest-node))

(with-eval-after-load 'shortdoc
  (modekit-set-major-mode-normal-keys 'shortdoc-mode
    "J" 'shortdoc-next
    "M-j" 'shortdoc-next-section
    "M-j" 'shortdoc-next-section
    "K" 'shortdoc-previous
    "M-k" 'shortdoc-previous-section
    "M-K" 'shortdoc-previous-section
    "q" 'quit-window
    "l" 'forward-char
    "h" 'backward-char
    "L" '_goto-eol
    "H" '_goto-bol))

(provide 'low-key-help-and-info)
