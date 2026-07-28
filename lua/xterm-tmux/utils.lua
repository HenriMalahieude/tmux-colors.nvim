local M = {}

--NOTE: Returns true on tmux session active in environment
function M.tmux_detect()
	return vim.env.TMUX ~= nil and vim.env.TMUX ~= "";
end

return M
