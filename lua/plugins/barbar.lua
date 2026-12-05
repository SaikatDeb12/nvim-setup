return {
	"romgrk/barbar.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	version = "^1.0.0",

	init = function()
		vim.g.barbar_auto_setup = false
	end,

	opts = {
		animation = true,
		insert_at_start = true,
		clickable = true,

		maximum_padding = 2,
		maximum_length = 10,
		minimum_length = 0,

		icons = {
			buffer_index = true,
			buffer_number = false,
			button = "",
			filetype = {
				enabled = true,
			},
		},
	},
	config = function(_, opts)
		require("barbar").setup(opts)

		local map = vim.keymap.set

		-- Move between buffers
		map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", { desc = "Previous buffer" })
		map("n", "<A-.>", "<Cmd>BufferNext<CR>", { desc = "Next buffer" })

		-- Reorder buffers
		map("n", "<A-S-Left>", "<Cmd>BufferMovePrevious<CR>", { desc = "Move buffer left" })
		map("n", "<A-S-Right>", "<Cmd>BufferMoveNext<CR>", { desc = "Move buffer right" })

		-- Go to buffer by position
		for i = 1, 9 do
			map("n", "<C-" .. i .. ">", "<Cmd>BufferGoto " .. i .. "<CR>", { desc = "Go to buffer " .. i })
		end

		map("n", "<A-0>", "<Cmd>BufferLast<CR>", { desc = "Last buffer" })
	end,
}
