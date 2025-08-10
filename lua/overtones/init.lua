local M = {}

function M.setup(opts)
	opts = opts or {}

	vim.cmd("hi clear")
	if vim.fn.exists("syntax_on") then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "overtones"

	require("overtones.highlights").setup()
	require("overtones.telescope").setup()
end

function M.load()
	M.setup()
end

return M

