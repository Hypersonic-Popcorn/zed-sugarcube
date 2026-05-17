;;; highlights.scm (Zed extension copy)
;;;
;;; This file lives in languages/sugarcube/ inside the Zed extension.
;;; It shadows (or can simply duplicate) the queries/highlights.scm from the
;;; tree-sitter grammar repo. Zed loads this file; the one in the grammar repo
;;; is used by the tree-sitter CLI (parse, test).
;;;
;;; Zed's supported capture names:
;;;   keyword, operator, string, number, boolean, comment, punctuation.*,
;;;   variable, variable.special, function, function.builtin, function.method,
;;;   type, type.builtin, attribute, tag, markup.heading, markup.link.*,
;;;   embedded, constant, property, namespace, constructor

;; ─── Passage headers ────────────────────────────────────────────────────────

(passage_header "::" @punctuation.special)
(passage_header (passage_name) @markup.heading)

(tag_list "[" @punctuation.bracket)
(tag_list "]" @punctuation.bracket)
(tag) @tag

(metadata) @string.special

;; ─── Macros ─────────────────────────────────────────────────────────────────

(macro "<<" @punctuation.special)
(macro ">>" @punctuation.special)
(end_macro "<<" @punctuation.special)
(end_macro ">>" @punctuation.special)
(end_macro "/" @operator)
(end_macro "end" @keyword)

; Built-in macro names
(macro
  (macro_name) @function.builtin
  (#match? @function.builtin
   "^(if|else|elseif|for|break|continue|set|unset|run|print|silently|nobr|capture|include|goto|return|script|widget|addclass|removeclass|toggleclass|copy|append|prepend|replace|remove|repeat|stop|timed|done|link|button|checkbox|listbox|numberbox|radiobutton|textarea|textbox|type|audio|cacheaudio|createaudiogroup|createplaylist|masteraudio|playlist|removeaudiogroup|removeplaylist|track|waitforaudio|back|choice|actions|click|clickreplace|clickappend|clickprepend|display|message|popup|dialog|notify|remember|forget|memorize|recall)$"))

; User-defined / custom macros
(macro (macro_name) @function)
(end_macro (macro_name) @function)

; <<script>> delimiters
(script_block "<<script>>" @keyword)
(script_block "<</script>>" @keyword)
; The body is marked @embedded so Zed can inject JavaScript highlighting
(script_block (raw_content) @embedded)

;; ─── Naked expression <<= … >> ──────────────────────────────────────────────

(naked_expression "<<=" @operator)
(naked_expression ">>" @punctuation.special)
(naked_expression (expression) @embedded)

;; ─── Variables ──────────────────────────────────────────────────────────────

(variable) @variable
(temp_variable) @variable.special

;; ─── Literals ───────────────────────────────────────────────────────────────

(string_literal) @string
(number_literal) @number
(bool_literal) @boolean

;; ─── Wiki links ─────────────────────────────────────────────────────────────

(wiki_link "[[" @punctuation.special)
(wiki_link "]]" @punctuation.special)
(wiki_link "|" @punctuation.delimiter)
(wiki_link label: (link_text) @markup.link.label)
(wiki_link target: (link_text) @markup.link.uri)

;; ─── Image links ────────────────────────────────────────────────────────────

(image_link "[img[" @punctuation.special)
(image_link "]]" @punctuation.special)
(image_link (url) @markup.link.uri)

;; ─── Styled text @@ ─────────────────────────────────────────────────────────

(styled_text "@@" @punctuation.special)
(styled_text ";" @punctuation.delimiter)
(styled_text (style) @attribute)

;; ─── Comments ────────────────────────────────────────────────────────────────

(sc_comment) @comment
(html_comment) @comment
