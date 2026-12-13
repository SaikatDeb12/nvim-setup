require("core.options")
require("core.keymaps")

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

-- options to make the title of Neovide show only the current root folder
vim.opt.title = true
vim.opt.titlestring = "%{fnamemodify(getcwd(), ':t')}"

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

require("lazy").setup({
	require("plugins.neotree"),
	-- require("plugins.triptych"),
	require("plugins.colortheme"),
	require("plugins.bufferline"),
	-- require("plugins.barbar"),
	require("plugins.alpha"),
	-- require("plugins.snacks"),
	require("plugins.lualine"),
	require("plugins.treesitter"),
	require("plugins.telescope"),
	require("plugins.lsp"),
	require("plugins.autocompletion"),
	require("plugins.autoformatting"),
	require("plugins.gitsigns"),
	require("plugins.indent-blankline"),
	require("plugins.misc"),
	require("plugins.ts-autotag"),
	-- require("plugins.wakatime"),
	require("plugins.cursorline"),
	-- require("plugins.noice"),
	require("plugins.neoscroll"),
	-- require("plugins.smear-cursor"),
	require("plugins.tailwindcss-colors"),
	require("plugins.luasnip"),
	require("plugins.competitive"),
	require("plugins.live-server"),
	require("plugins.oil"),
	require("plugins.go"),
	require("plugins.mini-bufremove"),
	require("plugins.undotree"),
	require("plugins.richCord"),
})

vim.o.background = "dark"
vim.cmd.colorscheme("catppuccin")
-- vim.cmd.colorscheme("solarized")

-- vim.cmd.colorscheme("ayu-mirage")
-- vim.cmd.colorscheme("tokyonight")
-- vim.cmd.colorscheme("bamboo")
-- vim.cmd.colorscheme("darcula-dark")
-- vim.cmd.colorscheme("kanagawa")
-- vim.cmd.colorscheme("miasma")
--
-- vim.cmd.colorscheme("sonokai")
-- vim.cmd.colorscheme("onedark")
-- Jellybean colorschemes:
-- Default (vibrant dark)

-- vim.cmd.colorscheme("vague")
-- vim.cmd.colorscheme("solarized-osaka")
-- vim.cmd.colorscheme("gruvbox")
--
-- vim.o.background = "dark" -- or "light" for light mode
-- vim.cmd([[colorscheme gruvbox]])
--
-- vim.cmd.colorscheme("nord")
--
-- vim.o.background = "dark"
-- vim.cmd([[colorscheme tokyonight]])

-- vim.o.background = "soft"
-- vim.g.everforest_background = "soft"
-- vim.cmd([[colorscheme everforest]])
