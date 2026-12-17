vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.showmode = false
vim.opt.clipboard = 'unnamedplus'
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes'
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
-- vim.opt.list = true
--vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
-- vim.opt.listchars:append({ tab = "│ " }) -- This will put a vertical line at every tab stop
vim.opt.inccommand = 'split'
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.expandtab = true
vim.smartindent = true
vim.autoindent = true
vim.opt.tabstop = 4
vim.opt.softtabstop=4
vim.opt.shiftwidth=4
vim.opt.backup = false
vim.opt.termguicolors = true
vim.opt.guifont = "monospace:h17"
vim.opt.wrap = true       -- Enable line wrapping
vim.opt.linebreak = true  -- Wrap long lines at a word boundary

-- REMAPS--
-- make another file and include it
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })

-- givivg context from code to ai agents or anywhere
vim.keymap.set("v", "<leader>cy", function()
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes("<Esc>", true, false, true),
    "x",
    false
  )

  local path = vim.fn.expand("%:.")
  local start_line = vim.fn.line("'<")
  local end_line = vim.fn.line("'>")
  local location

  if start_line == end_line then
    location = string.format("%s:%d", path, start_line)
  else
    location = string.format("%s:%d-%d", path, start_line, end_line)
  end

  vim.fn.setreg("+", location)
  vim.notify("Copied " .. location)
end, { desc = "Copy file location" })

--Plugin manager -> Lazy

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- lazy searches all plugins in the /lua/plugins/... so require the plugins folder, so that it will load all your plugins
require("lazy").setup("plugins")

-- no need for require("plugin_name").setup() because we add 

-- config = funtion ()
-- end

-- in all plugin_name.lua files, which requires themselves autometically

-- if not going by default setup then you yourself have to require them and use 

--require("plugin_name").setup(
--paste all custom config here
--)
