local use = require("plugin-util").use

return use("vim-wakatime", "wakatime/vim-wakatime", {
  pack = "opt",
  event = "VeryLazy",
})
