return {
	-- theme selector
	{
		"zaldih/themery.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("themery").setup({
				themes = {
					"catppuccin",
					"habamax",
					"minischeme",
					"gruber-darker",
					"tokyonight",
					"tokyonight-day",
					"tokyonight-night",
					"tokyonight-storm",
					"tokyonight-moon",
				},
				livePreview = true,
			})
		end,
	},

	{ "blazkowolf/gruber-darker.nvim" },

	{ "folke/tokyonight.nvim" },

	{
		"xiyaowong/transparent.nvim",
	},
}
