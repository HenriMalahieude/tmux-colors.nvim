local utils = require("tmux-colors.utils")

local M = {}

function M.setup(opts)
	opts = require("tmux-colors.config").extend(opts)

	if _G.xterm_tmux == nil then
		_G.xterm_tmux = {
			tmux_detect = false, --for external plugins like lualine
			tmux_prefer_active = false,
		}
	end

	_G.xterm_tmux.tmux_prefer_active = opts.tmux_detection.prefer_active

	if opts.tmux_detection.enabled then
		_G.xterm_tmux.tmux_detect = true
	end

	if opts.tmux_detection.enabled and utils.tmux_detect() then
		opts.style = opts.tmux_detection.active_style
	end

	local colors = require("tmux-colors.colors").setup(opts)
	local groups = require("tmux-colors.groups").setup(colors, opts)

	--In case not default
	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

    require("tmux-colors.highlights").setup()

	vim.o.termguicolors = true
	vim.g.colors_name = "tmux-colors-" .. opts.style

	for group, hl in pairs(groups) do
		hl = type(hl) == "string" and { link = hl } or hl
		if hl.style ~= nil then --Apparently style is not a highlight thing
			for k, v in pairs(hl.style) do
				hl[k] = v
			end
			hl.style = nil
		end
		vim.api.nvim_set_hl(0, group, hl)
	end

	if opts.terminal_colors then
		M.terminal(colors)
	end

	return colors, groups, opts
end

---@param colors ColorScheme
function M.terminal(colors)
	vim.g.terminal_color_0 = colors.terminal.color0
	vim.g.terminal_color_8 = colors.terminal.color8

	vim.g.terminal_color_7 = colors.terminal.color7
	vim.g.terminal_color_15 = colors.terminal.color15

	vim.g.terminal_color_1 = colors.terminal.color1
	vim.g.terminal_color_9 = colors.terminal.color9

	vim.g.terminal_color_2 = colors.terminal.color2
	vim.g.terminal_color_10 = colors.terminal.color10

	vim.g.terminal_color_3 = colors.terminal.color3
	vim.g.terminal_color_11 = colors.terminal.color11

	vim.g.terminal_color_4 = colors.terminal.color4
	vim.g.terminal_color_12 = colors.terminal.color12

	vim.g.terminal_color_5 = colors.terminal.color5
	vim.g.terminal_color_13 = colors.terminal.color13

	vim.g.terminal_color_6 = colors.terminal.color6
	vim.g.terminal_color_14 = colors.terminal.color14
end

return M
