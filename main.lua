local ffi = require( "ffi" )
local settings = require( "settings" )

ffi.cdef( lovr.filesystem.read( "cdef.c" ) )
user32 = ffi.load( "user32" )

local timeout_launch = 10
local hwnd = nil
local play_pause_state = 40045
local volume = 127

local command = {
	play = { keycode = settings.keycode_play, action = function() user32.PostMessageA( hwnd, ffi.C.WM_COMMAND, play_pause_state, 0 ) end },
	next = { keycode = settings.keycode_next, action = function() user32.PostMessageA( hwnd, ffi.C.WM_COMMAND, 40048, 0 ) end },
	prev = { keycode = settings.keycode_prev, action = function() user32.PostMessageA( hwnd, ffi.C.WM_COMMAND, 40044, 0 ) end },
	vol_up = { keycode = settings.keycode_vol_up, action = function() user32.SendMessageA( hwnd, ffi.C.WM_USER, volume, 122 ) end },
	vol_down = { keycode = settings.keycode_vol_down, action = function() user32.SendMessageA( hwnd, ffi.C.WM_USER, volume, 122 ) end },
}

local function clamp( min, max, v )
	if v < min then v = min end
	if v > max then v = max end
	return v
end

local function try_launch_winamp()
	local on_wine = false
	local res, ntdll = pcall( ffi.load, "ntdll.dll" )
	if res then
		on_wine = pcall( function() return ntdll.wine_get_version end )
	end

	local path = settings.winamp_path .. "\\winamp.exe"
	local start = lovr.timer.getTime()

	local f = io.open( path, "r" )
	if f then
		f:close()

		local cmd = string.format( 'start /min "" "%s"', path )

		if on_wine then
			cmd = string.format( 'start "" "%s"', path )
		end
		os.execute( cmd )

		while lovr.timer.getTime() - start < timeout_launch do
			hwnd = user32.FindWindowA( "Winamp v1.x", nil )
			if hwnd ~= nil then
				volume = user32.SendMessageA( hwnd, ffi.C.WM_USER, ffi.cast( "intptr_t", -666 ), 122 )
				command.play.action()
				return
			end
		end

		print( "timeout exceeded" )
		return
	else
		print( "file not found" )
		return
	end
end

function lovr.load()
	try_launch_winamp()
end

function lovr.quit()
	user32.SendMessageA( hwnd, ffi.C.WM_COMMAND, 40001, 0 )
end

function lovr.update( dt )
	for k, v in pairs( command ) do
		local pressed = bit.band( ffi.C.GetAsyncKeyState( v.keycode ), 0x0001 ) ~= 0

		if pressed then
			if k == "play" then
				play_pause_state = play_pause_state == 40045 and 40046 or 40045
			elseif k == "vol_up" then
				volume = volume + 10
			elseif k == "vol_down" then
				volume = volume - 10
			end

			volume = clamp( 0, 255, volume )
			v.action()
			-- print( k )
		end
	end

	lovr.timer.sleep( 0.2 )
end
