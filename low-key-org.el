;;; -*- lexical-binding: t; -*-

(require 'low-key-base)

(with-eval-after-load 'org
  (modekit-set-major-mode-normal-keys 'org-mode
    "RET" 'org-return

    ;; "M-i" #'outline-promote
    ;; "M-o" #'outline-demote

    "K" 'org-backward-paragraph
    "J" 'org-forward-paragraph

    "M-t" 'org-todo
    "M-p" 'org-set-property-and-value
    "M-i" 'org-inlinetask-insert-task

    "M-h" 'org-metaleft
    "M-H" 'org-shiftmetaleft
    ;; "M-H" #'org-promote-subtree

    "M-j" 'org-next-visible-heading
    "M-k" 'org-previous-visible-heading
    "M-J" 'org-move-subtree-down
    "M-K" 'org-move-subtree-up

    "C-M-j" 'org-forward-heading-same-level
    "C-M-k" 'org-backward-heading-same-level

    "M-l" 'org-metaright
    "M-L" 'org-shiftmetaright
    ;; "M-L" #'org-demote-subtree

    "H" 'org-beginning-of-line
    "L" 'ck-org-goto-eol))

(provide 'low-key-org)
