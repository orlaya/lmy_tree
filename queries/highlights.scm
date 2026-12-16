
; Comments
; ; ————————————————————————
(comment) @comment


;
;
; Keywords
; ————————————————————————
"verify" @keyword
"import" @keyword
"aka" @keyword


;
;
; Sections - the [WORKSPACE] style headers
; ————————————————————————

(section
  "[" @punctuation.bracket
  (identifier) @title
  "]" @punctuation.bracket)


;
;
;  Scope operators
; ————————————————————————

; OUTPUT::{ ... }
(scope_block
  name: (identifier) @label
  "::" @operator
  "{" @punctuation.bracket
  "}" @punctuation.bracket)

; server:: (entering a scope)
(scope_entry
  name: (identifier) @label
  "::" @operator)

; :: (returning to root)
(scope_return) @operator

"}" @punctuation.bracket


;
;
; Statements
; ————————————————————————

; Path pieces (used by both verify and import), coloured the same as Lume's.
; The package or alias is the part to look for, so everything up to the first
; slash stands out.
(path
  (path_name) @label)
(path
  (path_body
    (path_segment) @string.special))
(path
  (path_body
    "/" @punctuation.delimiter))
; Only for one that's still being typed, `import node:`. Any other is already
; part of the name or segment it's in.
(path ":" @label)
(path
  (path_body
    ":" @string.special))
(path
  (path_alias_prefix) @operator)
(path
  (path_relative_prefix) @punctuation.special)

; verify ombre::{ PNPM_CATALOGS, PNPM_SETTINGS }
(verify_statement "::" @operator)
(verify_statement "{" @punctuation.bracket)
(verify_statement "}" @punctuation.bracket)
(verify_statement "," @punctuation.delimiter)
(verify_statement (identifier) @title)

; import vite::{defineConfig}
(import_statement "::" @operator)
(import_statement "{" @punctuation.bracket)
(import_statement "}" @punctuation.bracket)
(import_statement "," @punctuation.delimiter)
(import_statement (identifier) @variable)


;
;
; Assignments
; ————————————————————————

; name: orlaya
(assignment
  key: (key) @property
  ":" @punctuation.delimiter)


;
;
; List items
; ————————————————————————

; -- coreWorkspace
(list_item
  (list_marker) @punctuation)

; xx done!
(done_item
  (done_marker) @punctuation.special)

; == in progress
(in_progress_item
  (in_progress_marker) @punctuation.special)


;
;
; Arrays
; ————————————————————————

(array "[" @punctuation.bracket)
(array "]" @punctuation.bracket)
(array "," @punctuation.delimiter)


;
;
; Variables
; ————————————————————————
(variable_dollar) @punctuation
(interpolation_dollar) @punctuation
; (variable_dollar) @punctuation.special
(variable_qualifier) @label
; (variable_qualifier) @property
(variable_dot) @punctuation.delimiter
(variable_segment) @variable
(interpolated_variable "{" @punctuation.bracket)
(interpolated_variable "}" @punctuation.bracket)


;
;
; Language injection
; ————————————————————————
(language_tag) @punctuation
(injection_delimiter) @punctuation


;
;
; Headings (inside tilde blocks)
; ————————————————————————
(heading_marker) @punctuation
(heading_content) @title
(heading (heading_content (emphasis) @title))
(heading (heading_content (strong_emphasis) @title))


;
;
; Fenced code blocks (inside tilde blocks)
; ————————————————————————
(fenced_code_delimiter) @punctuation
(fenced_code_language) @punctuation
(fenced_code_body) @none


;
;
; Inline formatting
; ————————————————————————
(inline_code) @text.literal
(emphasis_delimiter) @punctuation.delimiter
(emphasis) @emphasis
(strong_emphasis) @emphasis.strong
(strong_emphasis (emphasis) @emphasis.strong)
(emphasis_multiline) @emphasis
(strong_emphasis_multiline) @emphasis.strong
(strong_emphasis_multiline (emphasis_multiline) @emphasis.strong)


;
;
; Values
; ————————————————————————
(string) @string
(boolean) @boolean
(number) @number
"*" @punctuation.delimiter

; Version parts
(version_prefix) @operator
(version_digits) @string
(version_dot) @punctuation.delimiter
(version_dash) @punctuation.delimiter
(version_tag) @string.special


;
;
; Multiline blocks
; ————————————————————————
(fold_open) @punctuation
(fold_close) @punctuation
(fold_body) @string

(preserve_delimiter) @punctuation
(preserve_body) @string

(tilde_delimiter) @punctuation
(tilde_body) @text


;
;
;
; ————————————————————————
(raw_value) @string
(array_raw_value) @string
