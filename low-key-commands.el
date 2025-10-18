;;; low-key-commands.el -*- lexical-binding: t; -*-

(require 'low-key-base)

(cmdkit-make-cmd :symbol '_kill :op-fn #'kill-region :str-name "kill")
(cmdkit-make-cmd :symbol '_copy :op-fn #'copy-region-as-kill :str-name "copy")
(cmdkit-make-cmd :symbol '_mark :op-fn #'_mark-region :str-name "mark")
(cmdkit-make-cmd :symbol '_change :op-fn #'_change-region :str-name "change")

(transient-define-prefix _interact ()
  "Basic interaction commands."
  [:class transient-columns
   [:description "FILE"
    ("f" "find file" find-file)
    ("r" "recentf" consult-recent-file)
    ("R" "rename" _rename-current-file-and-buffer)]

   [:description "BUFFER"
    ("b" "switch buffer" consult-buffer)
    ("s" "save" save-buffer)
    ("k" "kill" _kill-this-buffer)
    ("n" "clone" clone-indirect-buffer-other-window)
    ("i" "ibuffer" ibuffer)
    (";" "treemacs" treemacs)]

   [:description "NAVIGATION"
    ("u" "imenu" consult-imenu)
    ("c" "goto char" avy-goto-char)
    ("w" "goto word" avy-goto-word-or-subword-1)
    ("l" "goto line" avy-goto-line)
    ("t" "goto timed" avy-goto-char-timer)]

   [:description "WINDOWS"
    ("0" "delete this" delete-window)
    ("1" "delete other" delete-other-windows)
    ("2" "split below" split-window-below)
    ("3" "split right" split-window-right)
    ("o" "goto other" other-window)
    ("p" "fullscreen" toggle-frame-maximized)]

   [:description "CLEANUP"
    ("W" "delete trailing whitespace" delete-trailing-whitespace)
    ("O" "delete horizontal space" delete-horizontal-space)
    ("L" "delete blank lines" delete-blank-lines)]

   [:description "COMMANDS"
    ("x" "M-x" execute-extended-command)
    ("V" "describe variable" describe-variable)
    ("F" "describe function" describe-function)
    ("K" "describe key" describe-key :transient nil)]])

(transient-define-prefix _registers-and-bookmarks ()
  "Register and bookmarks commands."
  [:class transient-columns
   [:description "REGISTERS"
    ("r" "save region or point" _register-dwim)
    ("j" "jump" jump-to-register)
    ("i" "insert" insert-register)
    ("l" "list" list-registers)
    ("m" "save macro" kmacro-to-register)]

   [:description "BOOKMARKS"
    ("b" "set" bookmark-set)
    ("J" "jump" bookmark-jump)
    ("D" "delete" bookmark-delete)
    ("L" "list" list-bookmarks)]])

;;; Modes
(defun _normal ()
  (interactive)
  (unless modekit-mode
    (modekit-mode 1)))

(defun _insert ()
  (interactive)
  (modekit-mode -1))

(defun _insert-bol ()
  (interactive)
  (_goto-bol)
  (_insert))

(defun _append ()
  (interactive)
  (unless (eolp)
    (forward-char 1))
  (_insert))

(defun _append-eol ()
  (interactive)
  (_goto-eol)
  (_insert))

;;; Keyboard quit

;; I don't like how C-g ends macro recording.
(defun _keyboard-quit (&rest _)
  (interactive)
  ;; Avoid adding the region to the window selection.
  (setq saved-region-selection nil)
  (let (select-active-regions)
    (deactivate-mark))
  (when completion-in-region-mode
    (completion-in-region-mode -1))

  (when (and (fboundp 'mc/keyboard-quit)
             (eq last-command this-command))
    (mc/keyboard-quit))

  (if (not modekit-mode)
      (_normal)
    (when (and (bound-and-true-p iedit-mode)
               (fboundp 'iedit--quit))
      (iedit--quit)))

  (let ((debug-on-quit nil))
    (signal 'quit nil)))

(advice-add 'keyboard-quit :around '_keyboard-quit)

(defun _keyboard-quit-dwim ()
  (interactive)
  (cond ((region-active-p)
         (_keyboard-quit))
        ((derived-mode-p 'completion-list-mode)
         (delete-completion-window))
        ((> (minibuffer-depth) 0)
         (abort-recursive-edit))
        (t (_keyboard-quit))))

;;; Movement
(defun _previous-line ()
  (interactive)
  (line-move -1 t))

(defun _backward-word (&optional arg)
  (interactive "^p")
  (if (looking-at-p "\\<")
      (backward-to-word arg)
    (backward-word arg)))

(defun lowkey-backward-to-symbol (&optional arg)
  (when (and arg (> arg 1))
    (forward-symbol (- (1- arg))))
  (skip-syntax-backward "^w_"))

(defun _backward-symbol (&optional arg)
  (interactive "^p")
  (if (and arg (< arg 0))
      (_forward-symbol (- arg))
    (if (looking-at-p "\\_<")
        (lowkey-backward-to-symbol arg)
      (forward-symbol (- arg)))))

(defun _forward-word (&optional arg)
  (interactive "^p")
  (if (looking-at-p "\\>")
      (forward-to-word arg)
    (forward-word arg)))

(defun lowkey-forward-to-symbol (&optional arg)
  (when (and arg (> arg 1))
    (forward-symbol (1- arg)))
  (skip-syntax-forward "^w_"))

(defun _forward-symbol (&optional arg)
  (interactive "^p")
  (if (and arg (< arg 0))
      (_backward-symbol (- arg))
    (if (looking-at-p "\\(\\_>\\|\\s-\\|\\s(\\|\\s)\\)")
        (lowkey-forward-to-symbol arg)
      (forward-symbol arg))))

(defun _goto-bol (&optional arg)
  (interactive "p")
  (setq arg (or arg 1))
  (let ((orig-pt (point)))
    (if (bound-and-true-p visual-line-mode)
        (progn (beginning-of-visual-line arg)
               (skip-syntax-forward "-"))
      (forward-line (if (< arg 0) arg (1- arg)))
      (back-to-indentation))
    (when (= orig-pt (point))
      (if (bound-and-true-p visual-line-mode)
          (beginning-of-visual-line arg)
        (beginning-of-line)))))

(defun _goto-eol (&optional arg)
  (interactive "^p")
  (if (bound-and-true-p visual-line-mode)
      (end-of-visual-line arg)
    (end-of-line arg)))

(defvar low-key--search-char-info nil)

;; Adapted from zap-up-to-char:
(defun _search-char-forward (arg char &optional dont-save)
  (interactive (list (prefix-numeric-value current-prefix-arg)
		             (read-char-from-minibuffer
                      "Forward to char: " nil 'read-char-history)))
  (let ((direction (if (>= arg 0) 1 -1))
        (char-str (if (= 13 char) "\n" (char-to-string char))))
    (forward-char direction)
    (unwind-protect
        (search-forward char-str nil nil arg)
      (backward-char direction))
    (unless dont-save
      (setq low-key--search-char-info (cons direction (string-to-char char-str))))))

(defun _search-char-backward (arg char &optional dont-save)
  (interactive (list (prefix-numeric-value current-prefix-arg)
		             (read-char-from-minibuffer
                      "Backward to char: " nil 'read-char-history)))
  (_search-char-forward (- arg) char dont-save))

(defun _repeat-search-char-forward ()
  (interactive)
  (when low-key--search-char-info
    (_search-char-forward 1 (cdr low-key--search-char-info) 'dont-save)))

(defun _repeat-search-char-backward ()
  (interactive)
  (when low-key--search-char-info
    (_search-char-forward -1 (cdr low-key--search-char-info) 'dont-save)))

;;; Narrow
(defun _narrow-dwim ()
  (interactive)
  (cond ((region-active-p)
         (narrow-to-region (region-beginning) (region-end)))
        ((and (bound-and-true-p org-mode)
              (fboundp 'org-narrow-to-subtree))
         (org-narrow-to-subtree))
        ((derived-mode-p 'prog-mode)
         (narrow-to-defun))))

;;; Editing
(defun _delete-char-or-region ()
  (interactive)
  (if (use-region-p)
      (kill-region (region-beginning) (region-end))
    (delete-char (if (eobp) -1 1) t)))

(defun _change-region (beg end)
  "Kills region and enters insert mode."
  (interactive "r")
  (kill-region beg end)
  (_insert))

(defun _change-char-internal ()
  (interactive)
  (let ((char (read-char-exclusive)))
    (when (characterp char)
      (while (memq char '(?\C-v ?\C-q))
        (setq char (read-char-exclusive)))
      (when (eq char ?\C-m) (setq char ?\n))
      (delete-char 1)
      (insert-and-inherit char)
      (when (eq char ?\n)
        (indent-according-to-mode))
      (forward-char -1))))

(defun _change-char ()
  "Wrapper that deals with changing the cursor to indicate Emacs
is waiting for a char."
  (interactive)
  (let ((prev-cursor cursor-type))
    (setq cursor-type 'hbar)
    (unwind-protect
        (call-interactively '_change-char-internal)
      (setq cursor-type prev-cursor))))

;;;; Indenting
(defun _indent-region-or-buffer ()
  "Indent a region if selected, otherwise the whole buffer."
  (interactive)
  (save-excursion
    (if (region-active-p)
        (progn (indent-region (region-beginning) (region-end))
               (message "Indented region."))
      (indent-region (point-min) (point-max))
      (message "Indented buffer."))))

;;;; Opening and Joining Lines
(defun _open-line-below-insert ()
  (interactive)
  (goto-char (pos-eol))
  (newline 1)
  (indent-according-to-mode)
  (_insert))

(defun _open-line-above-insert ()
  (interactive)
  (goto-char (pos-bol))
  (newline 1)
  (forward-char -1)
  (indent-according-to-mode)
  (_insert))

(defun _open-line-below-normal ()
  (interactive)
  ;; save-excursion is not enough here, so we save point explicitely.
  (let ((orig-pt (point)))
    (goto-char (pos-eol))
    (newline 1)
    (goto-char orig-pt)))

(defun _open-line-above-normal ()
  (interactive)
  (let ((orig-pt (point))
        (fix-pos nil))
    (save-excursion
      (goto-char (pos-bol))
      (setq fix-pos (eq orig-pt (point)))
      (newline 1))
    (when fix-pos (forward-line 1))))

(defun _join-line ()
  (interactive)
  (save-excursion
    (join-line -1)
    (let ((inhibit-message t))
      (indent-region (point-min) (point-max)))))

;;; Mark
(defun _mark-region (beg end)
  (interactive "r")
  (set-mark beg)
  (goto-char end))

(defun _goto-mark ()
  (interactive)
  (let ((omark (mark t)))
    (when omark
      (push-mark)
      (goto-char omark))))

;;; Files and buffers
(defun _kill-this-buffer ()
  (interactive)
  (kill-buffer (current-buffer)))

(defun _rename-current-file-and-buffer ()
  "Renames current buffer and file it is visiting."
  (interactive)
  (let ((name (buffer-name))
        (filename (buffer-file-name)))
    (if (not (and filename (file-exists-p filename)))
        (error "Buffer '%s' is not visiting a file!" name)
      (let ((new-name (read-file-name "New name: " filename)))
        (if (get-buffer new-name)
            (error "A buffer named '%s' already exists!" new-name)
          (rename-file filename new-name t)
          (rename-buffer new-name)
          (set-visited-file-name new-name)
          (save-buffer)
          (message "File '%s' successfully renamed to '%s'"
                   name (file-name-nondirectory new-name)))))))

;;; Registers
(defun _register-dwim ()
  (interactive)
  (if (region-active-p)
      (call-interactively 'copy-to-register)
    (call-interactively 'point-to-register)))

;;; Commands
(defun _shell-command-on-buffer (command)
  (interactive "sShell command on buffer: ")
  (shell-command-on-region (point-min) (point-max) command t))

(provide 'low-key-commands)

;; low-key-commands.el ends here
