return {
	-- theme selector
	{
		"zaldih/themery.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("themery").setup({
				themes = {
					"gruber-darker",
					"catppuccin",
					"habamax",
					"industry",
					"koehler",
					"lunaperche",
					"minischeme",
					"minicyan",
					"minispring",
					"minisummer",
					"miniblue",
					"miniautumn",
					"desert",
					"elflord",
					"evening",
					"blue",
					"darkblue",
					"default",
				},
				livePreview = true,
			})
		end,
	},

	{
		"blazkowolf/gruber-darker.nvim",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("gruber-darker")
		end,
	},

	{
		"xiyaowong/transparent.nvim",
	},
}
