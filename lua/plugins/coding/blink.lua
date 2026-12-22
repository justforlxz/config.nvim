return {
  "saghen/blink.cmp",
  dependencies = {
    "saghen/blink.lib",
    -- optional: provides snippets for the snippet source
    "rafamadriz/friendly-snippets",
  },
  build = function()
    -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
    -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
    require("blink.cmp").build():pwait()
  end,
  opts = {
    completion = {
      accept = { auto_brackets = { enabled = true } },
      menu = { border = "rounded" },
      documentation = {
        window = { border = "rounded" },
        auto_show = false,
      },
    },
  },
}
