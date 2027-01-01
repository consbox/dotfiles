require("colors")

hl.config({
	general = {
	    gaps_in  = 3,
	    gaps_out = 5,

	    border_size = 1,

	    col = {
		active_border   = { colors = {cyan, orange}, angle = 45 },
		inactive_border = background_alt,
	    },

	    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
	    resize_on_border = false,
	    allow_tearing = false,
	    layout = "master",
	},

	decoration = {
	    rounding       = 2,
	    rounding_power = 2,

	    shadow = { enabled = false },
	},

	animations = { enabled = false },

	misc = {
	    force_default_wallpaper = 0,
	    disable_hyprland_logo = true,
	    background_color = 0x1d2021,
	    middle_click_paste = false,
	},
})
