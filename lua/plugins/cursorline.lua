return {
	{
		"yamatsum/nvim-cursorline",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			vim.opt.cursorline = true

			local function set_cursorline()
				local bg = vim.o.background

				local colors = {
					dark = "#2b2a27",
					light = "#eee8d5",
				}

				vim.api.nvim_set_hl(0, "CursorLine", {
					bg = colors[bg] or colors.dark,
					underline = false,
				})
			end

			-- Initial highlight
			set_cursorline()

			local group = vim.api.nvim_create_augroup("CursorLineGroup", { clear = true })

			-- Reapply after changing colorschemes
			vim.api.nvim_create_autocmd("ColorScheme", {
				group = group,
				callback = set_cursorline,
			})

			-- Reapply when switching between insert and normal mode
			vim.api.nvim_create_autocmd({ "InsertEnter", "InsertLeave" }, {
				group = group,
				callback = set_cursorline,
			})

			-- Handle light/dark background changes
			vim.api.nvim_create_autocmd("OptionSet", {
				group = group,
				pattern = "background",
				callback = set_cursorline,
			})
		end,
	},
}
