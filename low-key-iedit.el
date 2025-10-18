;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(defvar iedit-occurrence-keymap-default)

(with-eval-after-load 'iedit
  (define-key iedit-occurrence-keymap-default [remap keyboard-escape-quit] nil)
  (define-key iedit-occurrence-keymap-default [remap keyboard-quit] nil))

(provide 'low-key-iedit)
