;;; low-key.el -- Idiosyncratic modal layer -*- lexical-binding: t -*-
;;; Commentary:
;;;
;;; Code:

(require 'low-key-base)
(require 'low-key-things)
(require 'low-key-commands)

(defun +normal-mode ()
  (interactive)
  (modekit-on))

(defun +insert-mode ()
  (interactive)
  (modekit-on))

;;; Hack to deal with terminal escape codes
(define-key input-decode-map (kbd "C-i") (kbd "C-H-i"))
(define-key input-decode-map (kbd "C-[") (kbd "C-H-["))
(define-key input-decode-map (kbd "C-m") (kbd "C-H-m"))

(cmdkit-register-object-key-pair :backward-key "w" :forward-key "e" :symbol 'word)
(cmdkit-register-object-key-pair :backward-key "W" :forward-key "E" :symbol 'symbol)
(cmdkit-register-object-key-pair :backward-key "Q" :forward-key "R" :symbol 'sentence)
(cmdkit-register-object-key-pair :backward-key "K" :forward-key "J" :symbol 'paragraph)
(cmdkit-register-object-key-pair :backward-key "(" :forward-key ")" :symbol 'paren)
(cmdkit-register-object-key-pair :backward-key "<" :forward-key ">" :symbol 'anybrace)
(cmdkit-register-object-key :key "f" :symbol 'defun :str-name "function")
(cmdkit-register-object-key :key "*" :symbol 'star)

(modekit-set-global-keys
 "RET" 'newline-and-indent)

(modekit-set-normal-keys
 "<SPC>" '_interact

  ;; FUNCTION KEYS
 "<f2>" 'ignore
 "<f3>" 'kmacro-start-macro-or-insert-counter
 "<f4>" 'kmacro-end-or-call-macro
 "<f5>" 'ignore
 "<f6>" 'ignore
 "<f7>" 'ignore
 "<f8>" 'ignore
 "<f9>" 'ignore
 "<f10>" 'ignore
 "<f11>" 'ignore
 "<f12>" 'ignore

  ;; NUMBER ROW
 "1" 'digit-argument
 "!" 'shell-command

 "2" 'digit-argument
 "@" 'ignore

 "3" 'digit-argument
 "#" 'isearch-forward-symbol-at-point

 "4" 'digit-argument
 "$" 'ignore

 "5" 'digit-argument
 "%" 'upcase-dwim

 "6" 'digit-argument
 "^" 'ignore

 "7" 'digit-argument
 "&" 'fill-paragraph

 "8" 'digit-argument
 "*" 'mark-paragraph

 "9" 'digit-argument
 "(" 'ignore ;; backward sexp or something?

 "0" 'digit-argument
 ")" 'ignore ;; forward sexp?

 "-" 'negative-argument
 "_" '_narrow-dwim

 "=" 'quoted-insert
 "+" 'widen

  ;; FIRST ROW
 "q" 'ignore
 "Q" 'backward-sentence

 "w" '_backward-word
 "W" '_backward-symbol

 "e" '_forward-word
 "E" '_forward-symbol

 "r" '_registers-and-bookmarks
 "R" 'forward-sentence

 "t" 'ignore
 "T" 'ignore

 "y" 'yank
 "Y" 'yank-from-kill-ring

 "u" 'universal-argument
 "U" 'ignore

 "i" '_open-line-above-normal
 "I" '_open-line-above-insert

 "o" '_open-line-below-normal
 "O" '_open-line-below-insert

 "p" 'mc/mark-next-like-this-word
 "M-p" 'mc/mark-previous-like-this-word
 "P" 'mc/mark-next-like-this-symbol
 "M-P" 'mc/mark-previous-like-this-symbol

 "[" 'scroll-down-line
 "{" 'scroll-down-command
 "M-{" 'backward-page

 "]" 'scroll-up-line
 "}" 'scroll-up-command
 "M-}" 'forward-page

 "\\" '_indent-region-or-buffer
 "|" 'ignore

  ;; SECOND ROW
 "a" '_append
 "A" '_append-eol

 "s" '_change
 "S" '_change

 "d" '_kill
 "D" '_kill

 "f" '_insert
 "F" '_insert-bol

 "g" 'keyboard-quit
 "G" '_join-line

 "h" 'backward-char
 "H" '_goto-bol

 "j" 'next-line
 "J" 'forward-paragraph

 "k" '_previous-line
 "K" 'backward-paragraph

 "l" 'forward-char
 "L" '_goto-eol

 ";" '_search-char-forward
 ":" '_search-char-backward

  ;; THIRD ROW
 "z" 'query-replace
 "Z" 'query-replace-regexp

 "x" '_delete-char-or-region
 "X" '_change-char

 "c" '_copy
 "C" '_copy

 "v" '_mark
 "V" 'linewise-mark

 "b" 'rectangle-mark-mode
 "B" 'ignore

 "n" 'sticky-region
 "N" '_goto-mark

 "m" 'execute-extended-command
 "M" 'move-to-window-line-top-bottom

 "," 'ignore
 "<" 'beginning-of-buffer

 "." 'cmdkit-repeat
 ">" 'end-of-buffer

 "/" 'isearch-forward-regexp
 "?" 'isearch-backward-regexp)

 ;;; CTRL- KEY CHORDS

(modekit-set-global-keys
 ;; Reserved:
 ;; "C-g"
 ;; "C-x"
 ;; "C-c"
 ;; "C-u"

 "C-g" 'keyboard-quit
 "C-c f" 'toggle-frame-maximized

 "C-!" 'shell-command
 "C-=" 'quoted-insert

 "C-q" 'ignore
 "C-w" 'backward-kill-word
 "C-e" 'ignore
 "C-r" 'isearch-backward

 "C-p" 'ignore
 "C-S-p" 'ignore
 "C-y" 'yank

 "C-t" 'ignore
 "C-S-t" 'ignore
 "C-]" 'scroll-up-line
 "C-H-[" 'scroll-down-line
 "C-\\" '_indent-region-or-buffer

 "C-a" 'ignore
 "C-s" 'isearch-forward
 "C-d" 'ignore
 "C-f" 'ignore
 "C-h" 'backward-char
 "C-S-h" '_goto-bol
 "C-j" 'next-line
 "C-k" 'previous-line
 "C-l" 'forward-char
 "C-S-l" '_goto-eol
 "C-;" 'comment-dwim

 "C-z" 'ignore
 "C-v" 'ignore
 "C-b" 'ignore
 "C-n" 'recenter-top-bottom
 "C-," 'undo-fu-only-undo
 "C-." 'undo-fu-only-redo
 "C-/" 'hippie-expand

 "C-<right>" 'ignore
 "C-<left>" 'ignore)

 ;;; META- KEY CHORDS

(modekit-set-global-keys
 "M--" 'ignore
 "M-=" 'ignore

 "M-q" 'quoted-insert
 "M-w" 'ignore
 "M-e" 'ignore
 "M-r" 'ignore                          ; sticky-region-detach
 "M-t" 'ignore
 "M-y" 'ignore
 "M-Y" 'ignore
 "M-u" 'ignore                          ; multiple-cursors
 "M-i" 'iedit-mode
 "M-o" 'ignore                          ; symbol-overlay
 "M-S-o" 'ignore
 "M-p" 'ignore
 "M-]" 'ignore
 "M-[" 'ignore
 "M-\\" 'ignore

 "M-a" 'ignore
 "M-s" 'ignore
 "M-d" 'ignore
 "M-f" 'ignore

 "M-g" 'ignore
 "M-h" 'ignore
 "M-j" 'ignore
 "M-k" 'ignore
 "M-l" 'ignore
 "M-;" 'ignore

 "M-z" 'ignore
 "M-x" #'execute-extended-command
 "M-v" 'ignore
 "M-b" 'ignore
 "M-n" 'ignore
 "M-m" 'ignore
 "M-," 'ignore
 "M-." 'ignore
 "M-/" 'ignore)

(require 'low-key-dired)
(require 'low-key-paredit)
(require 'low-key-org)
(require 'low-key-icomplete)
(require 'low-key-help-and-info)
(require 'low-key-iedit)
(require 'low-key-minibuffer)
(require 'low-key-multiple-cursors)


(provide 'low-key)

;;; low-key.el ends here
