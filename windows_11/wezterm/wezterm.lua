local wezterm = require("wezterm")
local mux = wezterm.mux
local act = wezterm.action

local config = {}
if wezterm.config_builder then
	config = wezterm.config_builder()
end

config.window_close_confirmation = "NeverPrompt"

config.skip_close_confirmation_for_processes_named = {
	"bash",
	"sh",
	"zsh",
	"fish",
	"tmux",
	"nu",
	"cmd.exe",
	"pwsh.exe",
	"powershell.exe",
	"wsl.exe",
	"wslhost.exe",
	"wslrelay.exe",
	"conhost.exe",
	"OpenConsole.exe",
}
config.window_background_opacity = 0.8
-- WSL domain that starts in the Linux home folder
config.wsl_domains = {
	{
		name = "WSL:Ubuntu-26.04",
		distribution = "Ubuntu-26.04",
		default_cwd = "~",
	},
}

config.font = wezterm.font("JetBrains Mono")
config.font_size = 16
config.default_domain = "WSL:Ubuntu-26.04" -- matches a WSL distro name from `wsl -l -v`

-- New tab (Ctrl+Shift+T) always opens in ~
config.keys = {
	{ key = "v", mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },
	{ key = "t", mods = "CTRL|SHIFT", action = act.SpawnCommandInNewTab({ cwd = "~" }) },
}

-- The "+" button in the tab bar does the same
wezterm.on("new-tab-button-click", function(window, pane, button, default_action)
	if button == "Left" then
		window:perform_action(act.SpawnCommandInNewTab({ cwd = "~" }), pane)
		return false
	end
end)

return config
