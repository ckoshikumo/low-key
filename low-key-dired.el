;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(defun _dired-back-to-top ()
  (interactive)
  (goto-char (point-min))
  (dired-next-line 3))

(defun _dired-jump-to-bottom ()
  (interactive)
  (goto-char (point-max))
  (dired-next-line -1))

(with-eval-after-load 'dired
  (modekit-set-major-mode-normal-keys 'dired-mode
    "q" 'quit-window
    "j" 'dired-next-line
    "k" 'dired-previous-line
    "<" '_dired-back-to-top
    ">" '_dired-jump-to-bottom
    "m" 'dired-mark
    "d" 'dired-flag-file-deletion
    "u" 'dired-unmark
    "g" 'revert-buffer
    "x" 'dired-do-flagged-delete
    "(" 'dired-hide-details-mode
    "+" 'dired-create-directory
    "C" 'dired-do-copy
    '("r" "R") 'dired-do-rename
    "TAB" 'dired-subtree-toggle
    "M-j" 'dired-next-dirline
    "M-k" 'dired-prev-dirline
    "M-h" 'dired-subtree-up
    "M-l" 'dired-subtree-down
    "RET" 'dired-find-file)

  (modekit-set-map-keys 'dired-mode-map
    "<" '_dired-back-to-top
    ">" '_dired-jump-to-bottom
    "j" 'dired-next-line
    "k" 'dired-previous-line))

(provide 'low-key-dired)
