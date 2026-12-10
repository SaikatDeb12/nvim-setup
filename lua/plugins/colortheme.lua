return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "latte",
				transparent_background = false,
				term_colors = true,

				styles = {
					comments = { "italic" },
					conditionals = { "italic" },
					functions = {},
					keywords = {},
					strings = {},
				},

				integrations = {
					cmp = true,
					gitsigns = true,
					nvimtree = true,
					treesitter = true,
					native_lsp = {
						enabled = true,
					},
				},
			})
		end,
	},
	{
		"maxmx03/solarized.nvim",
		lazy = false,
		priority = 1000,

		config = function()
			vim.o.termguicolors = true

			-- Change to "dark" or "light"
			vim.o.background = "dark"

			require("solarized").setup({
				transparent = {
					enabled = false,
				},

				styles = {
					enabled = true,
					comments = {},
					functions = {},
					variables = {},
					keywords = {},
					strings = {},
				},

				plugins = {
					treesitter = true,
					lspconfig = true,
					cmp = true,
					gitsigns = true,
					telescope = true,
					nvimtree = true,
					bufferline = true,
				},
			})
		end,
	},
	{
		"sainnhe/sonokai",
		lazy = false,
		priority = 1000,
		config = function()
			vim.g.sonokai_style = "atlantis"
			vim.g.sonokai_transparent_background = 0
		end,
	},
	{
		"xiantang/darcula-dark.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
	},
	{
		"wtfox/jellybeans.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			italics = true,
			bold = true,
			flat_ui = true, -- toggles "flat UI" for pickers
			background = {
				dark = "jellybeans", -- default dark palette
				light = "jellybeans_muted", -- default light palette
			},
			plugins = {
				all = false,
				auto = true, -- will read lazy.nvim and apply the colors for plugins that are installed
			},
			on_highlights = function(highlights, colors) end,
			on_colors = function(colors) end,
		}, -- Optional
	},
	{
		"ribru17/bamboo.nvim",
		config = function()
			require("bamboo").setup({
				transparent = false, -- Built-in option
				colors = {
					-- bg = "#1e1e1e90", -- Background with 90% opacity
					bg = "#1e1e1e50",
				},
			})
		end,
	},
	{
		{
			"folke/tokyonight.nvim",
			opts = {
				style = "moon",
				transparent = true, -- Built-in option
				styles = {
					sidebars = "transparent",
					floats = "transparent",
				},
			},
		},
	},
	{
		"olimorris/onedarkpro.nvim",
		config = function()
			require("onedarkpro").setup({
				options = {
					transparency = true, -- Built-in transparency
				},
			})
		end,
	},
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = true,
		priority = 1000,
		opts = function()
			return {
				transparent = true,
			}
		end,
	},
	{
		"vague2k/vague.nvim",
		config = function()
			require("vague").setup({
				-- optional configuration
			})
		end,
	},
	{
		"Shatur/neovim-ayu",
	},
	{
		"xero/miasma.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"ellisonleao/gruvbox.nvim",
		-- "morhetz/gruvbox",
	},
	-- {
	-- 	"folke/tokyonight.nvim",
	-- },
	{
		"arcticicestudio/nord-vim",
	},
	-- {
	-- 	"joshdick/onedark.vim",
	-- },
	{
		"rebelot/kanagawa.nvim",
	},
	{
		"sainnhe/everforest",
	},
}
