-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local discipline = require("baracuda.discipline")
discipline.cowboy()

local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Increment/Decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G")

-- Jumplist: Ctrl+o goes back, Alt+o goes forward. The default <C-i> is the
-- same key as <Tab> in most terminals, and <Tab> switches tabs here
keymap.set("n", "<M-o>", "<C-i>", { noremap = true, silent = true, desc = "Jump Forward" })

-- New tab
keymap.set("n", "te", ":tabedit", opts)
keymap.set("n", "<tab>", ":tabnext<Return>", opts)
keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)

-- Split window
keymap.set("n", "ss", ":split<Return>", opts)
keymap.set("n", "sv", ":vsplit<Return>", opts)

-- Move window
keymap.set("n", "sh", "<C-w>h")
keymap.set("n", "sk", "<C-w>k")
keymap.set("n", "sj", "<C-w>j")
keymap.set("n", "sl", "<C-w>l")

-- Resize window
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

-- Diagnostics
keymap.set("n", "<C-j>", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, opts)

-- Insert mode: Ctrl+Backspace deletes the previous word, like Windows.
-- <C-BS> alone doesn't fire in this terminal, so also bind <C-h>, which
-- is what Ctrl+Backspace actually sends here (confirmed empirically).
keymap.set("i", "<C-BS>", "<C-w>", opts)
keymap.set("i", "<C-h>", "<C-w>", opts)

-- Ctrl+z undoes, like everywhere else (replaces the default "suspend")
keymap.set({ "n", "x" }, "<C-z>", "<Cmd>undo<CR>", { silent = true, desc = "Undo" })
keymap.set("i", "<C-z>", "<Cmd>undo<CR>", { silent = true, desc = "Undo" })
