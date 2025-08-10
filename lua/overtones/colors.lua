local M = {}

local function hsl_to_rgb(h, s, l)
	h = h / 360
	s = s / 100
	l = l / 100

	local r, g, b

	if s == 0 then
		r, g, b = l, l, l
	else
		local function hue_to_rgb(p, q, t)
			if t < 0 then
				t = t + 1
			end
			if t > 1 then
				t = t - 1
			end
			if t < 1 / 6 then
				return p + (q - p) * 6 * t
			end
			if t < 1 / 2 then
				return q
			end
			if t < 2 / 3 then
				return p + (q - p) * (2 / 3 - t) * 6
			end
			return p
		end

		local q = l < 0.5 and l * (1 + s) or l + s - l * s
		local p = 2 * l - q
		r = hue_to_rgb(p, q, h + 1 / 3)
		g = hue_to_rgb(p, q, h)
		b = hue_to_rgb(p, q, h - 1 / 3)
	end

	return math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5)
end

local function rgb_to_hex(r, g, b)
	return string.format("#%02x%02x%02x", r, g, b)
end

function M.hsl(h, s, l)
	local r, g, b = hsl_to_rgb(h, s, l)
	return rgb_to_hex(r, g, b)
end

function M.get_colors()
	local colors = {}

	colors.bg = "#1a1a1a"
	colors.bg_alt = "#242424"
	colors.bg_highlight = "#2e2e2e"
	colors.fg = M.hsl(40, 100, 85)
	colors.fg_alt = M.hsl(40, 100, 70)
	colors.fg_dim = M.hsl(40, 100, 55)

	colors.main = M.hsl(40, 100, 50)
	colors.main_bright = M.hsl(40, 100, 65)
	colors.main_dim = M.hsl(40, 100, 35)
	colors.main_darker = M.hsl(40, 100, 25)

	colors.highlight = M.hsl(160, 100, 50)
	colors.highlight_dim = M.hsl(160, 100, 35)

	colors.comment = M.hsl(40, 30, 40)
	colors.selection = M.hsl(40, 100, 20)
	colors.visual = M.hsl(40, 100, 25)
	colors.search = M.hsl(40, 100, 30)

	colors.error = M.hsl(0, 100, 60)
	colors.warning = M.hsl(30, 100, 60)
	colors.info = M.hsl(200, 100, 60)
	colors.hint = M.hsl(160, 100, 60)

	colors.diff_add = M.hsl(120, 100, 25)
	colors.diff_delete = M.hsl(0, 100, 25)
	colors.diff_change = M.hsl(40, 100, 25)
	colors.diff_text = M.hsl(40, 100, 35)

	return colors
end

return M

