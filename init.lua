require("settings")
require("plugins._lazy-nvim")
require("mappings"):setup()
require("commands")
require("autocmds")
require("highlight")
require("macros")
require("unique")
-- NOTE: Semantic tokens are intentionally last
require("lsp.semantic-tokens"):sanitize()

require("unique.raw-identifiers.lib")
