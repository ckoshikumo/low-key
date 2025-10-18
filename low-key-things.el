;;; -*- lexical-binding: t; -*-

(require 'thingkit)

(thingkit-define-thing 'double-quote
    :delimiters "\"")

(thingkit-define-thing 'single-quote
    :delimiters "'")

(thingkit-define-thing 'backtick
    :delimiters "`")

(thingkit-define-thing 'underscore
    :delimiters "_")

(thingkit-define-thing 'star
    :delimiters "*")

(thingkit-define-thing 'plus
    :delimiters "+")

(thingkit-define-thing 'equal
    :delimiters "=")

(thingkit-define-thing 'slash
    :delimiters "/")

(thingkit-define-thing 'latex-quote
    :delimiters '("`" . "'"))

(thingkit-define-thing 'paren
    :delimiters '("(" . ")"))

(thingkit-define-thing 'bracket
    :delimiters '("[" . "]"))

(thingkit-define-thing 'brace
    :delimiters '("{" . "}"))

(thingkit-define-thing 'angle
    :delimiters '("<" . ">"))

(thingkit-define-thing 'anybrace
    :delimiters '(("(" . ")")
                  ("[" . "]")
                  ("{" . "}")
                  ("<" . ">")))

(provide 'low-key-things)
