; extends

type: (field_expression
  member: (identifier) @type
  (#lua-match? @type "^%u"))

; hacky fix to prevent boolean negation of function being colored as error union
function: (error_union_type
  ok: (identifier) @function)
