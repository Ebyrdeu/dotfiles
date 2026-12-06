vim.pack.add({
	{ src = github("nvim-lua/plenary.nvim.git") },
	{ src = github("kyazdani42/nvim-web-devicons.git") },
	{ src = github("nvim-telescope/telescope-fzf-native.nvim.git") },
	{ src = github("nvim-telescope/telescope.nvim.git") },
})

local telescope = require("telescope")
telescope.setup({
	defaults = {
		file_ignore_patterns = { ".cache", ".git/", "node_modules/" },
	},
})

pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader><leader>", function()
	builtin.find_files({ hidden = true })
end, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>sr", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>sf", builtin.live_grep, { desc = "Telescope live grep" })
