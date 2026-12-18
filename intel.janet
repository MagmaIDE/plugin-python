# Pure-Janet JetBrains-style language intelligence for python.

(def- python-keywords ["False" "None" "True" "and" "as" "assert" "async" "await" "break" "case" "class" "continue" "def" "del" "elif" "else" "except" "finally" "for" "from" "global" "if" "import" "in" "is" "lambda" "match" "nonlocal" "not" "or" "pass" "raise" "return" "try" "while" "with" "yield"])
(def- python-stdlib ["print" "len" "range" "enumerate" "zip" "map" "filter" "sorted" "sum" "any" "all" "isinstance" "dataclass" "Path" "Optional" "dict" "list" "set"])
(def- python-symbol-rules [["def " "function"] ["async def " "function"] ["class " "class"]])
(def- python-import-prefixes ["import " "from "])

(lang-intel/define "python"
  {:keywords python-keywords
    :completions (janet-intel/context-completions "python" python-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "python" buf path text python-symbol-rules python-import-prefixes))
    :hover (janet-intel/hover-with-ast "python")
    :inspections [(janet-intel/todo-inspection "python")
                  (janet-intel/trailing-ws-inspection "python")]
    :intentions [(janet-intel/flip-eq-intention "python")
                 (janet-intel/doc-comment-intention "python" "#")]})
