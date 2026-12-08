return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- main rewrite does not support lazy-loading
    build = ":TSUpdate",
    dependencies = {
      {
        "windwp/nvim-ts-autotag",
        config = function()
          require("nvim-ts-autotag").setup({
            opts = {
              enable_close = true,
              enable_rename = true,
              enable_close_on_slash = true,
            },
          })
        end,
      },
    },
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})

      vim.treesitter.language.register("bash", "zsh")
      vim.treesitter.language.register("json", "jsonc")

      local ensure_installed = {
        "bash",
        "csv",
        "css",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "php",
        "phpdoc",
        "python",
        "regex",
        "toml",
        "typescript",
        "vim",
        "vimdoc",
        "vue",
        "yaml",
      }

      -- Async, no-op for already installed parsers; don't wait during startup.
      ts.install(ensure_installed)

      local indent_disable = { python = true, yaml = true }

      local function highlight_disabled(lang, buf)
        local max_filesize = 100 * 1024 -- 100 KB
        local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
        if ok and stats and stats.size > max_filesize then
          return true
        end
        return false
      end

      local function start(buf)
        if not vim.api.nvim_buf_is_valid(buf) then
          return
        end

        local ft = vim.bo[buf].filetype
        if not ft or ft == "" then
          return
        end

        local ok_lang, lang = pcall(vim.treesitter.language.get_lang, ft)
        lang = (ok_lang and lang) or ft
        if not lang or lang == "" then
          return
        end

        if highlight_disabled(lang, buf) then
          return
        end

        local ok_start = pcall(vim.treesitter.start, buf, lang)
        if not ok_start then
          return
        end

        -- Match previous behavior: disable regex syntax when treesitter is active.
        pcall(vim.api.nvim_set_option_value, "syntax", "off", { buf = buf })

        if not indent_disable[lang] then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      local group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(args)
          start(args.buf)
        end,
      })

      -- Handle buffers already loaded before this config ran.
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype ~= "" then
          start(buf)
        end
      end

      if vim.fn.exists(":TSInstallInfo") == 0 then
        vim.api.nvim_create_user_command("TSInstallInfo", function()
          local installed = ts.get_installed()
          table.sort(installed)
          vim.notify(
            ("Installed parsers (%d): %s"):format(#installed, table.concat(installed, ", ")),
            vim.log.levels.INFO,
            { title = "nvim-treesitter" }
          )
        end, { desc = "Show installed treesitter parsers" })
      end

      -- Treesitter-based folding (Neovim built-in foldexpr).
      vim.opt.foldmethod = "expr"
      if vim.treesitter and vim.treesitter.foldexpr then
        vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      else
        vim.opt.foldexpr = "0"
      end
      vim.opt.foldenable = true
    end,
  },
}
