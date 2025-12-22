-- text object hack because of fucking renaming woke fuck.
-- package.preload["nvim-treesitter.configs"] = function()
--  return require("nvim-treesitter.config")
-- end

-- vim env
vim.env.CC = "gcc"

-- Tab to spaces
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4


-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", 
    "clone", 
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- Leader key (before lazy setup)
vim.g.mapleader = ","

-- Plugins
require("lazy").setup({
  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    dependencies = {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "master"
    },
    config = function()
        local configs = require("nvim-treesitter.configs")

        configs.setup({
            -- Text objects
            ensure_installed = { "lua", "vim", "markdown", "php", "typescript"}, -- whatever you need
            highlight = { enable = false },
            indent    = { enable = true },

            textobjects = {
                select = {
                    enable = true,
                    lookahead = true,
                    keymaps = {
                        ["af"] = "@function.outer",
                        ["if"] = "@function.inner",
                        ["ac"] = "@class.outer",
                        ["ic"] = "@class.inner",
                        ["ai"] = "@conditional.outer",
                        ["ii"] = "@conditional.inner",
                        ["al"] = "@loop.outer",
                        ["il"] = "@loop.inner",
                        ["am"] = "@call.outer",
                        ["im"] = "@call.inner",
                        ["ab"] = "@block.outer",
                        ["ib"] = "@block.inner",
                        ["aa"] = "@parameter.outer",
                        ["ia"] = "@parameter.inner",
                    },
                },
                move = {
                   enable = true,
                   goto_next_start = {
                      ["öf"] = "@function.outer",
                      ["öc"] = "@class.outer",
                   },
                   goto_next_end = {
                      ["äf"] = "@function.outer",
                      ["öc"] = "@class.outer",
                   }
                }
            }
    	})
	end
  },
  -- Surround
  {
    "kylechui/nvim-surround",
    config = function()
      require("nvim-surround").setup()
    end
  },
  -- Flash (moved inside the table)
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "<leader><leader>w", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash Jump" },
    },
  }
})

-- Settings
vim.opt.clipboard = "unnamedplus"
vim.opt.history = 40

-- jj to escape
vim.keymap.set("i", "jj", "<Esc>")

-- Highlighted yank
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 400 })
  end
})

-- VSCode-specific keybindings
if vim.g.vscode then
  local vscode = require("vscode")
  
  vim.keymap.set("n", "gr", function() vscode.call("editor.action.referenceSearch.trigger") end)
  vim.keymap.set("n", "<leader>pa", function() vscode.call("alternate.alternateFile") end)
  vim.keymap.set("n", "<leader>ps", function() vscode.call("alternate.alternateFileInSplit") end)
  vim.keymap.set("n", "<leader>yf", function() vscode.call("workbench.action.files.copyPathOfActiveFile") end)
end

-- VSCode - Folding
if vim.g.vscode then
  local vscode = require("vscode")
  
  -- Your existing mappings...
  vim.keymap.set("n", "gr", function() vscode.call("editor.action.referenceSearch.trigger") end)
  vim.keymap.set("n", "<leader>pa", function() vscode.call("alternate.alternateFile") end)
  vim.keymap.set("n", "<leader>ps", function() vscode.call("alternate.alternateFileInSplit") end)
  vim.keymap.set("n", "<leader>yf", function() vscode.call("workbench.action.files.copyPathOfActiveFile") end)
  
  -- Folding
  vim.keymap.set("n", "zc", function() vscode.call("editor.fold") end)
  vim.keymap.set("n", "zo", function() vscode.call("editor.unfold") end)
  vim.keymap.set("n", "zC", function() vscode.call("editor.foldRecursively") end)
  vim.keymap.set("n", "zO", function() vscode.call("editor.unfoldRecursively") end)
  vim.keymap.set("n", "za", function() vscode.call("editor.toggleFold") end)
  vim.keymap.set("n", "zM", function() vscode.call("editor.foldAll") end)
  vim.keymap.set("n", "zR", function() vscode.call("editor.unfoldAll") end)
end
