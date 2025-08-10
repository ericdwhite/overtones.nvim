local colors = require("overtones.colors").get_colors()

local M = {}

function M.setup()
	local highlights = {
		TelescopeNormal = { fg = colors.fg, bg = colors.bg_alt },
		TelescopeBorder = { fg = colors.bg_highlight, bg = colors.bg_alt },
		TelescopePromptNormal = { fg = colors.fg, bg = colors.bg_highlight },
		TelescopePromptBorder = { fg = colors.bg_highlight, bg = colors.bg_highlight },
		TelescopePromptTitle = { fg = colors.bg, bg = colors.main },
		TelescopePromptPrefix = { fg = colors.main },
		TelescopePromptCounter = { fg = colors.comment },

		TelescopeResultsNormal = { fg = colors.fg, bg = colors.bg_alt },
		TelescopeResultsBorder = { fg = colors.bg_highlight, bg = colors.bg_alt },
		TelescopeResultsTitle = { fg = colors.bg, bg = colors.main_dim },

		TelescopePreviewNormal = { fg = colors.fg, bg = colors.bg },
		TelescopePreviewBorder = { fg = colors.bg_highlight, bg = colors.bg },
		TelescopePreviewTitle = { fg = colors.bg, bg = colors.main_darker },

		TelescopeSelection = { fg = colors.main, bg = colors.selection },
		TelescopeSelectionCaret = { fg = colors.highlight },
		TelescopeMultiSelection = { fg = colors.highlight },
		TelescopeMultiIcon = { fg = colors.highlight },

		TelescopeMatching = { fg = colors.highlight, bold = true },

		TelescopeResultsClass = { fg = colors.main },
		TelescopeResultsConstant = { fg = colors.main },
		TelescopeResultsField = { fg = colors.fg },
		TelescopeResultsFunction = { fg = colors.main_bright },
		TelescopeResultsMethod = { fg = colors.main_bright },
		TelescopeResultsOperator = { fg = colors.fg_alt },
		TelescopeResultsStruct = { fg = colors.main },
		TelescopeResultsVariable = { fg = colors.fg },
		TelescopeResultsLineNr = { fg = colors.comment },
		TelescopeResultsIdentifier = { fg = colors.fg },
		TelescopeResultsNumber = { fg = colors.main },
		TelescopeResultsComment = { fg = colors.comment },
		TelescopeResultsSpecialComment = { fg = colors.highlight },

		TelescopeResultsDiffAdd = { fg = colors.diff_add },
		TelescopeResultsDiffChange = { fg = colors.diff_change },
		TelescopeResultsDiffDelete = { fg = colors.diff_delete },
		TelescopeResultsDiffUntracked = { fg = colors.main },
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M

