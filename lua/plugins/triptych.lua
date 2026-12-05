return {
	"simonmclean/triptych.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
		"antosha417/nvim-lsp-file-operations",
	},

	opts = {
		mappings = {
			show_help = "g?",
			jump_to_cwd = ".",

			nav_left = "h",
			nav_right = { "l", "<CR>" },

			open_hsplit = "-",
			open_vsplit = "|",
			open_tab = "<C-t>",

			cd = "<leader>cd",

			delete = "d",
			add = "a",
			copy = "c",
			rename = "r",
			rename_from_scratch = "R",
			cut = "x",
			paste = "p",

			quit = "q",
			toggle_hidden = "<leader>.",
			toggle_collapse_dirs = "z",
		},

		options = {
			dirs_first = true,
			show_hidden = true,
			collapse_dirs = true,

			line_numbers = {
				enabled = false,
				relative = false,
			},

			file_icons = {
				enabled = true,
				directory_icon = "",
				fallback_file_icon = "",
			},

			responsive_column_widths = {
				["0"] = { 0, 0.5, 0.5 },
				["120"] = { 0.2, 0.3, 0.5 },
				["200"] = { 0.25, 0.25, 0.5 },
			},

			syntax_highlighting = {
				enabled = true,
				debounce_ms = 100,
			},

			backdrop = 60,
			transparency = 0,
			border = "rounded",

			max_height = 45,
			max_width = 180,

			margin_x = 4,
			margin_y = 2,
		},

		git_signs = {
			enabled = true,
		},

		diagnostic_signs = {
			enabled = true,
		},
	},

	keys = {
		{
			"<leader>e",
			"<cmd>Triptych<CR>",
			desc = "Toggle Triptych",
		},
	},
}
