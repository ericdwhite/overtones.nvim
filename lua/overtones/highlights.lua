local colors = require("overtones.colors").get_colors()

local M = {}

function M.setup()
	local highlights = {
		Normal = { fg = colors.fg, bg = colors.bg },
		NormalFloat = { fg = colors.fg, bg = colors.bg_alt },
		NormalNC = { fg = colors.fg_alt, bg = colors.bg },

		Comment = { fg = colors.comment, italic = true },

		Constant = { fg = colors.main },
		String = { fg = colors.main_bright },
		Character = { fg = colors.main_bright },
		Number = { fg = colors.main },
		Boolean = { fg = colors.main },
		Float = { fg = colors.main },

		Identifier = { fg = colors.fg },
		Function = { fg = colors.main_bright },

		Statement = { fg = colors.main_dim },
		Conditional = { fg = colors.main_dim },
		Repeat = { fg = colors.main_dim },
		Label = { fg = colors.main_dim },
		Operator = { fg = colors.fg_alt },
		Keyword = { fg = colors.main_dim },
		Exception = { fg = colors.main_dim },

		PreProc = { fg = colors.main_darker },
		Include = { fg = colors.main_darker },
		Define = { fg = colors.main_darker },
		Macro = { fg = colors.main_darker },
		PreCondit = { fg = colors.main_darker },

		Type = { fg = colors.main },
		StorageClass = { fg = colors.main },
		Structure = { fg = colors.main },
		Typedef = { fg = colors.main },

		Special = { fg = colors.highlight },
		SpecialChar = { fg = colors.highlight },
		Tag = { fg = colors.highlight },
		Delimiter = { fg = colors.fg_alt },
		SpecialComment = { fg = colors.highlight, italic = true },
		Debug = { fg = colors.highlight },

		Underlined = { underline = true },
		Ignore = { fg = colors.comment },
		Error = { fg = colors.error },
		Todo = { fg = colors.highlight, bold = true },

		LineNr = { fg = colors.comment },
		CursorLineNr = { fg = colors.main, bold = true },
		CursorLine = { bg = colors.bg_highlight },
		CursorColumn = { bg = colors.bg_highlight },
		ColorColumn = { bg = colors.bg_highlight },

		SignColumn = { bg = colors.bg },
		Folded = { fg = colors.comment, bg = colors.bg_alt },
		FoldColumn = { fg = colors.comment, bg = colors.bg },

		VertSplit = { fg = colors.bg_highlight },
		WinSeparator = { fg = colors.bg_highlight },

		Pmenu = { fg = colors.fg, bg = colors.bg_alt },
		PmenuSel = { fg = colors.bg, bg = colors.main },
		PmenuSbar = { bg = colors.bg_highlight },
		PmenuThumb = { bg = colors.main },

		TabLine = { fg = colors.fg_alt, bg = colors.bg_alt },
		TabLineFill = { bg = colors.bg_alt },
		TabLineSel = { fg = colors.main, bg = colors.bg },

		StatusLine = { fg = colors.fg, bg = colors.bg_alt },
		StatusLineNC = { fg = colors.comment, bg = colors.bg_alt },

		Search = { fg = colors.bg, bg = colors.search },
		IncSearch = { fg = colors.bg, bg = colors.main },
		CurSearch = { fg = colors.bg, bg = colors.highlight },

		Visual = { bg = colors.visual },
		VisualNOS = { bg = colors.visual },

		MatchParen = { fg = colors.highlight, bold = true },

		Directory = { fg = colors.main },
		Title = { fg = colors.main, bold = true },

		ErrorMsg = { fg = colors.error },
		WarningMsg = { fg = colors.warning },
		ModeMsg = { fg = colors.main },
		MoreMsg = { fg = colors.main },
		Question = { fg = colors.main },

		NonText = { fg = colors.comment },
		SpecialKey = { fg = colors.comment },
		Whitespace = { fg = colors.comment },

		DiffAdd = { bg = colors.diff_add },
		DiffChange = { bg = colors.diff_change },
		DiffDelete = { bg = colors.diff_delete },
		DiffText = { bg = colors.diff_text },

		SpellBad = { undercurl = true, sp = colors.error },
		SpellCap = { undercurl = true, sp = colors.warning },
		SpellLocal = { undercurl = true, sp = colors.info },
		SpellRare = { undercurl = true, sp = colors.hint },

		DiagnosticError = { fg = colors.error },
		DiagnosticWarn = { fg = colors.warning },
		DiagnosticInfo = { fg = colors.info },
		DiagnosticHint = { fg = colors.hint },

		DiagnosticUnderlineError = { undercurl = true, sp = colors.error },
		DiagnosticUnderlineWarn = { undercurl = true, sp = colors.warning },
		DiagnosticUnderlineInfo = { undercurl = true, sp = colors.info },
		DiagnosticUnderlineHint = { undercurl = true, sp = colors.hint },

		LspReferenceText = { bg = colors.bg_highlight },
		LspReferenceRead = { bg = colors.bg_highlight },
		LspReferenceWrite = { bg = colors.bg_highlight },

		["@variable"] = { fg = colors.fg },
		["@variable.builtin"] = { fg = colors.main_dim },
		["@variable.parameter"] = { fg = colors.fg_alt },
		["@variable.member"] = { fg = colors.fg },

		["@constant"] = { fg = colors.main },
		["@constant.builtin"] = { fg = colors.main },
		["@constant.macro"] = { fg = colors.main_darker },

		["@module"] = { fg = colors.main },
		["@module.builtin"] = { fg = colors.main_dim },

		["@string"] = { fg = colors.main_bright },
		["@string.documentation"] = { fg = colors.main_bright, italic = true },
		["@string.regexp"] = { fg = colors.highlight },
		["@string.escape"] = { fg = colors.highlight },
		["@string.special"] = { fg = colors.highlight },

		["@character"] = { fg = colors.main_bright },
		["@character.special"] = { fg = colors.highlight },

		["@number"] = { fg = colors.main },
		["@number.float"] = { fg = colors.main },

		["@boolean"] = { fg = colors.main },

		["@function"] = { fg = colors.main_bright },
		["@function.builtin"] = { fg = colors.main_bright },
		["@function.call"] = { fg = colors.main_bright },
		["@function.macro"] = { fg = colors.main_darker },

		["@function.method"] = { fg = colors.main_bright },
		["@function.method.call"] = { fg = colors.main_bright },

		["@constructor"] = { fg = colors.main },
		["@operator"] = { fg = colors.fg_alt },

		["@keyword"] = { fg = colors.main_dim },
		["@keyword.coroutine"] = { fg = colors.main_dim },
		["@keyword.function"] = { fg = colors.main_dim },
		["@keyword.operator"] = { fg = colors.main_dim },
		["@keyword.import"] = { fg = colors.main_darker },
		["@keyword.type"] = { fg = colors.main },
		["@keyword.modifier"] = { fg = colors.main_dim },
		["@keyword.repeat"] = { fg = colors.main_dim },
		["@keyword.return"] = { fg = colors.main_dim },
		["@keyword.debug"] = { fg = colors.highlight },
		["@keyword.exception"] = { fg = colors.main_dim },
		["@keyword.conditional"] = { fg = colors.main_dim },
		["@keyword.conditional.ternary"] = { fg = colors.main_dim },
		["@keyword.directive"] = { fg = colors.main_darker },
		["@keyword.directive.define"] = { fg = colors.main_darker },

		["@type"] = { fg = colors.main },
		["@type.builtin"] = { fg = colors.main },
		["@type.definition"] = { fg = colors.main },

		["@attribute"] = { fg = colors.main_darker },
		["@property"] = { fg = colors.fg },

		["@label"] = { fg = colors.main_dim },

		["@punctuation.delimiter"] = { fg = colors.fg_alt },
		["@punctuation.bracket"] = { fg = colors.fg_alt },
		["@punctuation.special"] = { fg = colors.highlight },

		["@comment"] = { fg = colors.comment, italic = true },
		["@comment.documentation"] = { fg = colors.comment, italic = true },

		["@comment.error"] = { fg = colors.error },
		["@comment.warning"] = { fg = colors.warning },
		["@comment.todo"] = { fg = colors.highlight, bold = true },
		["@comment.note"] = { fg = colors.info },

		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },

		["@markup.heading"] = { fg = colors.main, bold = true },
		["@markup.heading.1"] = { fg = colors.main, bold = true },
		["@markup.heading.2"] = { fg = colors.main_bright, bold = true },
		["@markup.heading.3"] = { fg = colors.main_dim, bold = true },
		["@markup.heading.4"] = { fg = colors.main_darker, bold = true },
		["@markup.heading.5"] = { fg = colors.main_darker },
		["@markup.heading.6"] = { fg = colors.main_darker },

		["@markup.quote"] = { fg = colors.comment, italic = true },
		["@markup.math"] = { fg = colors.highlight },

		["@markup.link"] = { fg = colors.highlight, underline = true },
		["@markup.link.label"] = { fg = colors.main_bright },
		["@markup.link.url"] = { fg = colors.highlight, underline = true },

		["@markup.raw"] = { fg = colors.main_bright },
		["@markup.raw.block"] = { fg = colors.main_bright },

		["@markup.list"] = { fg = colors.main_dim },
		["@markup.list.checked"] = { fg = colors.highlight },
		["@markup.list.unchecked"] = { fg = colors.main_dim },

		["@diff.plus"] = { fg = colors.diff_add },
		["@diff.minus"] = { fg = colors.diff_delete },
		["@diff.delta"] = { fg = colors.diff_change },

		["@tag"] = { fg = colors.main },
		["@tag.attribute"] = { fg = colors.main_bright },
		["@tag.delimiter"] = { fg = colors.fg_alt },
	}

	for group, opts in pairs(highlights) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M

