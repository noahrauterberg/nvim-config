return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  module = "telescope",

  config = function()
    require('telescope').setup({
      defaults = {
        path_display = { "truncate" },
        file_ignore_patterns = {
          "^%.git/",
          "^dist/",
          "^build/",
          "^target/",
          "^node_modules/",
          "/%.git/",
          "/dist/",
          "/build/",
          "/target/",
          "/node_modules/",
        },
      },
      pickers = {
        find_files = {
          -- Include gitignored and hidden files, minus VCS, dependency and build dirs
          find_command = {
            "rg", "--files", "--color", "never", "--hidden", "--no-ignore",
            "--glob", "!**/.git",
            "--glob", "!**/node_modules/",
            "--glob", "!**/dist/",
            "--glob", "!**/build/",
            "--glob", "!**/target/",
            "--glob", "!**/.next/",
            "--glob", "!**/.venv/",
            "--glob", "!**/venv/",
            "--glob", "!**/__pycache__/",
            "--glob", "!**/.cache/",
            "--glob", "!**/.DS_Store",
          },
        },
      },
    })

    local preview_utils = require("telescope.previewers.utils")
        preview_utils.ts_highlighter = function(bufnr, ft)
            local lang = vim.treesitter.language.get_lang(ft) or ft
            if not lang or lang == "" then
                return false
            end

            return pcall(vim.treesitter.start, bufnr, lang)
        end

    local builtin = require('telescope.builtin')

    vim.keymap.set("n", "<leader>fg", builtin.git_files, {})
    vim.keymap.set("n", "<leader>fw", builtin.live_grep, {})
    vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
    vim.keymap.set("n", "<leader>fd", builtin.diagnostics, {})
    vim.keymap.set("n", "<leader>gs", builtin.git_status, {})

    -- More LSP related keymaps
    vim.keymap.set("n", "<leader>lds", builtin.lsp_document_symbols, {})
    vim.keymap.set("n", "<leader>gi", builtin.lsp_implementations, {})
    vim.keymap.set("n", "<leader>gr", builtin.lsp_references, {})

    vim.keymap.set('n', '<leader>pws', function()
      local word = vim.fn.expand("<cword>")
      builtin.grep_string({ search = word })
    end)
    vim.keymap.set('n', '<leader>pWs', function()
      local word = vim.fn.expand("<cWORD>")
      builtin.grep_string({ search = word })
    end)
  end
}
