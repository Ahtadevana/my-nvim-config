return {
	--[[
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		lazy = false,

		config = function()
			require("catppuccin").setup({
				flavour = "mocha",
				no_italic = false,

				styles = {
					comments = { "italic" },
					conditionals = { "italic" },
					loops = { "italic" },
					functions = { "italic" },
					keywords = { "italic" },
					strings = {},
					variables = {},
					numbers = {},
					booleans = { "italic" },
					properties = {},
					types = { "italic" },
				},

				custom_highlights = function(colors)
					return {
						["@keyword.return"] = { style = { "italic" } },
						["@keyword.exception"] = { style = { "italic" } },
						["@keyword.operator"] = { style = { "italic" } },

						["@type.builtin"] = { style = { "italic" } },
						["@constant.builtin"] = { style = { "italic" } },

						["@function.builtin"] = { style = { "italic" } },
						["@constructor"] = { style = { "italic" } },
					}
				end,
			})

			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
    ]]
	--

	--tsoding theme (tweaked types)
	{
		"ring0-rootkit/ring0-dark.nvim",
		priority = 1000,
		init = function()
			vim.cmd.colorscheme("ring0dark")

			local yellow = "#ffdd33"
			for _, group in ipairs({
				-- type
				"Type",
				"@type",
				"@type.builtin",
				"@type.definition",

				--[[
				-- function
				"Function",
				"@function",
				"@function.call",
				"@function.method",
				"@function.method.call",
                ]]
				--

				-- preprocessor directives
				"@keyword.directive",
				"@keyword.directive.define",

				-- macro identifiers
				"@constant.macro",
				"@function.macro",
			}) do
				vim.api.nvim_set_hl(0, group, {
					fg = yellow,
					bold = true,
				})
			end

			local green = "#73c936"
			for _, group in ipairs({
				"special",
			}) do
				vim.api.nvim_set_hl(0, group, {
					fg = green,
				})
			end
		end,
	},

	--[[
	{
		"pustota-theme/pustota.nvim",
		version = "*",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		priority = 1000,

		config = function()
			vim.cmd.colorscheme("pustota")
		end,
	},
    ]]
	--

	{
		"xiyaowong/transparent.nvim",
	},
}
