local M = {}

M.defaults = {
  -- Plugins that must be present at startup opt out explicitly (colorscheme, Oil).
  lazy = true,
}

M.ui = {
  icons = {
    ft = "",
    lazy = "󰂠 ",
    loaded = "",
    not_loaded = "",
  },
}

M.performance = {
  rtp = {
    disabled_plugins = {
      "2html_plugin",
      "tohtml",
      "getscript",
      "getscriptPlugin",
      "gzip",
      "logipat",
      "netrw",
      "netrwPlugin",
      "netrwSettings",
      "netrwFileHandlers",
      "matchit",
      "tar",
      "tarPlugin",
      "rrhelper",
      "spellfile_plugin",
      "vimball",
      "vimballPlugin",
      "zip",
      "zipPlugin",
      "tutor",
      "rplugin",
      "synmenu",
      "optwin",
      "compiler",
      "bugreport",
    },
  },
}

return M
