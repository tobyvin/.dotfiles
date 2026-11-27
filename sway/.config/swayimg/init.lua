swayimg.text.visible = false
swayimg.text.timeout = 2
swayimg.text.color = 0xffffffff
swayimg.text.background = 0xee000000

local mode = function(mode)
	return function()
		swayimg.mode = mode
	end
end

local fs = function()
	swayimg.fullscreen = not swayimg.fullscreen
end

local aa = function()
	swayimg.antialiasing = not swayimg.antialiasing
end

local info_show = function()
	swayimg.text.visible = true
end

local info_held = false
local info_hold = function()
	info_held = not info_held
	swayimg.text.timeout = info_held and 0 or 2
	swayimg.text.visible = info_held
end

local switch = function(dir)
	return function()
		swayimg.viewer.open(dir)
	end
end

local select = function(dir)
	return function()
		swayimg.gallery.select(dir)
	end
end

local pos = function(x, y)
	return function()
		local wnd = swayimg.get_window_size()
		local pos = swayimg.viewer.get_position()
		swayimg.viewer.set_abs_position(math.floor(pos.x + wnd.width * x), math.floor(pos.y + wnd.height * y))
	end
end

local rotate = function(angle)
	return function()
		swayimg.viewer.rotate(angle)
	end
end

swayimg.viewer.set_window_background(0x00000000)
swayimg.viewer.set_image_background(0x00000000)
swayimg.viewer.on_key("q", swayimg.exit)
swayimg.viewer.on_key(".", mode("gallery"))
swayimg.viewer.on_key("g", switch("first"))
swayimg.viewer.on_key("Shift+g", switch("last"))
swayimg.viewer.on_key({ "Ctrl+p", "Left" }, switch("prev"))
swayimg.viewer.on_key({ "Ctrl+n", "Right" }, switch("next"))
swayimg.viewer.on_key("l", pos(-0.05, 0))
swayimg.viewer.on_key("h", pos(0.05, 0))
swayimg.viewer.on_key("j", pos(0, -0.05))
swayimg.viewer.on_key("k", pos(0, 0.05))
swayimg.viewer.on_key("f", fs)
swayimg.viewer.on_key("a", aa)
swayimg.viewer.on_key("]", rotate(90))
swayimg.viewer.on_key("[", rotate(270))
swayimg.viewer.on_key("m", swayimg.viewer.mark_image)
swayimg.viewer.on_key("i", info_show)
swayimg.viewer.on_key("Shift+i", info_hold)
swayimg.viewer.on_key("Ctrl+l", swayimg.viewer.reset)
swayimg.viewer.on_scroll(function(kmods, horizontal, vertical)
	if kmods == "Ctrl" then
		if vertical then
			local mouse = swayimg.get_mouse_pos()
			local scale = swayimg.viewer.scale
			swayimg.viewer.set_abs_scale(scale - scale * vertical / 5.0, mouse.x, mouse.y)
		end
	else
		local pos = swayimg.viewer.get_position()
		swayimg.viewer.set_abs_position(pos.x + math.floor(horizontal * 100), pos.y + math.floor(vertical * 100))
	end
end)

swayimg.gallery.thumb_size = 200 -- thumbnail size in pixels
swayimg.gallery.aspect = "fill" -- thumbnail aspect ratio
swayimg.gallery.padding_size = 5 -- padding between thumbnails
swayimg.gallery.border_size = 5 -- border size for selected thumbnail
swayimg.gallery.border_color = 0xffaaaaaa -- border color for selected thumbnail
swayimg.gallery.selected_scale = 1.15 -- scale for selected thumbnail
swayimg.gallery.selected_color = 0xff404040 -- background color for selected thumbnail
swayimg.gallery.unselected_color = 0xff202020 -- background color for unselected thumbnail
swayimg.gallery.window_color = 0xff000000 -- window background color
swayimg.gallery.pinch_factor = 100.0 -- pinch gesture factor
swayimg.gallery.hover = true -- enable mouse following
swayimg.gallery.cache = 100 -- number of thumbnails stored in memory
swayimg.gallery.preload = false -- preloading invisible thumbnails
swayimg.gallery.embedded_thumb = true -- use embedded thumbnails
swayimg.gallery.pstore = false -- enable persistent storage for thumbnails
swayimg.gallery.text = { -- text layer scheme
	topleft = {
		"File:\t{name}",
	},
	topright = {
		"{list.index} of {list.total}",
	},
}
swayimg.gallery.on_key("q", swayimg.exit)
swayimg.gallery.on_key("Return", mode("viewer"))
swayimg.gallery.on_key("f", fs)
swayimg.gallery.on_key("a", aa)
swayimg.gallery.on_key("i", info_show)
swayimg.gallery.on_key("Shift+i", info_hold)
swayimg.gallery.on_key("m", swayimg.gallery.mark_image)
swayimg.gallery.on_key({ "g", "Home" }, select("first"))
swayimg.gallery.on_key({ "Shift+g", "End" }, select("last"))
swayimg.gallery.on_key({ "h", "Left" }, select("left"))
swayimg.gallery.on_key({ "j", "Down" }, select("down"))
swayimg.gallery.on_key({ "k", "Up" }, select("up"))
swayimg.gallery.on_key({ "l", "Right" }, select("right"))
swayimg.gallery.on_key({ "Ctrl+p", "prior" }, select("pgup"))
swayimg.gallery.on_key({ "Ctrl+n", "next" }, select("pgdown"))
swayimg.gallery.on_scroll(function(kmods, horizontal, vertical)
	if kmods == "Ctrl" then
		swayimg.gallery.thumb_size = math.max(swayimg.gallery.thumb_size + math.floor(-vertical / 1), 0)
	else
		if horizontal then
			swayimg.gallery.select(horizontal > 0 and "left" or "right")
		end
		if vertical then
			swayimg.gallery.select(vertical > 0 and "up" or "down")
		end
	end
end)
