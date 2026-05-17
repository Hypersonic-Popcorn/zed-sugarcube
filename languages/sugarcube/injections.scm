;;; injections.scm (Zed extension copy)
;;;
;;; Tells Zed which subtrees should be highlighted with another grammar.

;; <<script>> … <</script>>  → JavaScript
(script_block
  (raw_content) @injection.content
  (#set! injection.language "javascript"))

;; StoryStylesheet passage body → CSS
(passage
  (passage_header
    (passage_name) @_name
    (#eq? @_name "StoryStylesheet"))
  (passage_body) @injection.content
  (#set! injection.language "css"))

;; StoryScript passage body → JavaScript
(passage
  (passage_header
    (passage_name) @_name
    (#eq? @_name "StoryScript"))
  (passage_body) @injection.content
  (#set! injection.language "javascript"))

;; Passages with [script] tag → JavaScript
(passage
  (passage_header
    (tag_list
      (tag) @_tag
      (#eq? @_tag "script")))
  (passage_body) @injection.content
  (#set! injection.language "javascript"))

;; Naked expression → JavaScript expression
(naked_expression
  (expression) @injection.content
  (#set! injection.language "javascript"))

;; Control/assignment macro args → JavaScript
(macro
  (macro_name) @_name
  (#match? @_name "^(set|if|elseif|for|run|capture|remember|forget|memorize|recall|unset)$")
  (macro_args) @injection.content
  (#set! injection.language "javascript"))
