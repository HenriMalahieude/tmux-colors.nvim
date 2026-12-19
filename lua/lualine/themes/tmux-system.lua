local utils = require("tmux-colors.utils");
local colorscheme = require("tmux-colors.colors");

function generate()
	local colors, opts = colorscheme.setup({style = "tmux-system"})

	local hl = {}

	hl.normal = {
		a = { bg = colors.green, fg = colors.black, gui = "bold" },
		b = { bg = colors.green, fg = colors.black, gui = "bold" },
		c = { bg = colors.green, fg = colors.black, gui = "bold" },
	}

	hl.insert = {
		a = { bg = colors.lime, fg = colors.black, gui = "bold" },
	}

	hl.command = {
		a = { bg = colors.aqua, fg = colors.black, gui = "bold" },
	}

	hl.visual = {
		a = { bg = colors.bg_visual, fg = colors.fg_visual, gui = "bold" },
	}

	hl.replace = {
		a = { bg = colors.silver, fg = colors.black, gui = "bold" },
	}

	hl.terminal = {
		a = { bg = colors.fuchsia, fg = colors.black, gui = "bold" },
	}

	hl.inactive = {
		a = { bg = colors.gray, fg = colors.black},
		b = { bg = colors.gray, fg = colors.black},
		c = { bg = colors.gray, fg = colors.black},
	}

	--If tmux is active or active style preferred
	if (_G.xterm_tmux.tmux_prefer_active or (_G.xterm_tmux.tmux_detect and utils.tmux_detect())) then

		hl.normal.b = {bg = colors.directory, fg = colors.black, gui = "bold"}
		hl.normal.c = {bg = colors.black, fg = colors.fg_gutter, gui = "bold"}
	end

	return hl
end

return generate()
