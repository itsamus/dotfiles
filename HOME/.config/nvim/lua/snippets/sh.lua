local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
  s("fn-doc", {
    t({ "# Beschrijving: " }), i(1, "korte uitleg"),
    t({ "", "# Argumenten:   " }), i(2, "$1 - beschrijving"),
    t({ "", "# Retourneert:  " }), i(3, "0 bij succes, 1 bij fout"),
    t({ "", "" }),
  }),

  s("var-doc", {
    t({ "# " }), i(1, "doel van variabele"),
    t({ "", "" }), i(2, "VAR_NAAM"), t({ "=" }), i(3, "waarde"),
  }),
}
