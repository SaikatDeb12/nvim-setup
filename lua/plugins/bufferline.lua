return {
	"akinsho/bufferline.nvim",
	dependencies = {
		"moll/vim-bbye",
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		require("bufferline").setup({
			options = {
				mode = "buffers",
				themable = true,
				numbers = "none",
				close_command = "Bdelete! %d",
				buffer_close_icon = "✗",
				close_icon = "✗",
				path_components = 1,
				modified_icon = "●",
				left_trunc_marker = "",
				right_trunc_marker = "",
				max_name_length = 30,
				max_prefix_length = 30,
				tab_size = 21,
				diagnostics = false,
				diagnostics_update_in_insert = false,
				color_icons = true,
				show_buffer_icons = true,
				show_buffer_close_icons = true,
				show_close_icon = true,
				persist_buffer_sort = true,
				separator_style = { "│", "│" },
				enforce_regular_tabs = true,
				always_show_bufferline = true,
				show_tab_indicators = false,

				indicator = {
					style = "none",
				},

				icon_pinned = "󰐃",
				minimum_padding = 1,
				maximum_padding = 5,
				maximum_length = 15,
				sort_by = "insert_at_end",
			},

			highlights = {
				separator = {
					fg = "#434C5E",
				},
				buffer_selected = {
					bold = true,
					italic = false,
				},
			},
		})

		local map = vim.keymap.set

		-- Navigate between buffers
		map("n", "<A-,>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })

		map("n", "<A-.>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })

		-- Reorder buffers
		map("n", "<A-S-Left>", "<Cmd>BufferLineMovePrev<CR>", { desc = "Move buffer left" })

		map("n", "<A-S-Right>", "<Cmd>BufferLineMoveNext<CR>", { desc = "Move buffer right" })

		-- Jump to buffer by position
		for i = 1, 9 do
			map("n", "<C-" .. i .. ">", "<Cmd>BufferLineGoToBuffer " .. i .. "<CR>", { desc = "Go to buffer " .. i })
		end

		map("n", "<A-0>", "<Cmd>BufferLineGoToBuffer -1<CR>", { desc = "Go to last buffer" })
	end,
}
