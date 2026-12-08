local function builtin(name)
  return function()
    require("telescope.builtin")[name]()
  end
end

return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      -- Needed by load_extension("fzf") below; bundle it with Telescope so it
      -- is loaded before the plugin's config runs.
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      require("telescope").setup({
        defaults = {
          layout_strategy = "bottom_pane",
          layout_config = {
            bottom_pane = {
              prompt_position = "top",
              width = { padding = 0 },
              height = 0.6,
            },
          },
          sorting_strategy = "ascending",
          border = true,
        },
        pickers = {
          find_files = { hidden = true },
          live_grep = { no_ignore = true },
          diagnostics = { bufnr = 0 },
          buffers = { sort_mru = true, ignore_current_buffer = true },
        },
      })

      require("telescope").load_extension("fzf")
    end,
    -- With lazy loading enabled globally, mappings must live on the spec so
    -- pressing one loads Telescope before invoking the picker.
    keys = {
      { "<leader>f", builtin("find_files"), desc = "Find Files" },
      { "<leader>,", builtin("find_files"), desc = "Find Files" },
      { "<leader>.", builtin("buffers"), desc = "Buffers" },
      { "<leader>e", builtin("buffers"), desc = "Buffers" },
      { "<leader>/", builtin("live_grep"), desc = "Live Grep" },
      { "<leader>R", builtin("oldfiles"), desc = "Recent Files" },
      { "<leader>C", builtin("commands"), desc = "Commands" },
      { "<leader>:", builtin("command_history"), desc = "Command History" },
      { "<leader>r", builtin("registers"), desc = "Registers" },
      { "<leader>H", builtin("help_tags"), desc = "Help Tags" },
      { "<leader>gb", builtin("git_branches"), desc = "Git Branches" },
      { "<leader>gc", builtin("git_commits"), desc = "Git Commits" },
      { "<leader>gs", builtin("git_status"), desc = "Git Status" },
      { "<leader>gS", builtin("git_stash"), desc = "Git Stash" },
      { "<leader>gC", builtin("git_bcommits"), desc = "Git Buffer Commits" },
      { "<leader>sm", builtin("marks"), desc = "Marks" },
      { "<leader>sM", builtin("man_pages"), desc = "Man Pages" },
      { "<leader>st", builtin("tags"), desc = "Tags" },
      { "<leader>sD", builtin("diagnostics"), desc = "Diagnostics (workspace)" },
      {
        "<leader>sd",
        function()
          require("telescope.builtin").diagnostics({ bufnr = 0 })
        end,
        desc = "Diagnostics (buffer)",
      },
      { "gd", builtin("lsp_definitions"), desc = "LSP Definitions" },
      { "gi", builtin("lsp_implementations"), desc = "LSP Implementations" },
      { "gR", builtin("lsp_references"), desc = "LSP References" },
      { "<leader>D", builtin("lsp_document_symbols"), desc = "LSP Document Symbols" },
    },
  },
}
