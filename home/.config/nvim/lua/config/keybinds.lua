vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map("n", "<Space>", "<Nop>", { silent = true })
map("i", "jj", "<Esc>")
map("n", ";", ":")
map({ "n", "v" }, "<C-l>", "<cmd>nohlsearch<CR>")

map("n", "n", "nzz")
map("n", "N", "Nzz")
map("n", "*", "*zz")
map("n", "#", "#zz")
map("n", "g*", "g*zz")

map({ "n", "v" }, "H", "^")
map({ "n", "v" }, "L", "$")
map("n", "j", "gj")
map("n", "k", "gk")

map("v", "<C-j>", ":m '>+1<CR>gv=gv")
map("v", "<C-k>", ":m '<-2<CR>gv=gv")

map("n", "<Tab>", "<cmd>bnext<CR>")
map("n", "<S-Tab>", "<cmd>bprev<CR>")

map({ "n", "v" }, "<leader>y", '"+y')
map("n", "<leader>Y", '"+yg_')
map("n", "<leader>gy", '"+ygg')
map("n", "<leader>pp", '"+p')

map("n", "<leader>o", ":Neotree toggle<CR>", { silent = true, desc = "Toggle Neo-tree" })
map("n", "<leader>ne", ':e <C-R>=expand("%:p:h") . "/"<CR>')
map("n", "<leader>q", "<cmd>bd<CR>")

map("n", "<leader>wv", "<C-w>v")
map("n", "<leader>ws", "<C-w>s")
map("n", "<leader>ww", "<C-w>w")
map("n", "<leader>wu", "<C-w>c")
map("n", "<leader>wo", "<C-w>o")

map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })
map("n", "<leader>vrr", "<cmd>source $MYVIMRC<CR>")
