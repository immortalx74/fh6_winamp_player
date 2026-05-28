# FH6 Winamp player

Simple utility that lets you control Winamp with your controller/wheel while playing the game

What you'll need
----------------
1. An installation of Winamp
2. A utillity like [AntiMicroX](https://www.antimicrox.com/) or [JoyToKey](https://joytokey.net/en/) that can simulate keystrokes with a controller or racing wheel

How to use
----------
1. Get the archive from Releases and extract it anywhere you like
2. Set your Winamp installation path by editing 'settings.lua'
3. If you want to change the default key bindings, set your desired keycodes in 'settings.lua'. You can find a list of virtual keycodes [here](https://learn.microsoft.com/en-us/windows/win32/inputdev/virtual-key-codes)
4. Map the same bindings you have in 'settings.lua' in AntiMicroX (or the utillity of your choice)
5. Launch the game and the app (order doesn't matter)

Notes
----
The app works by monitoring key strokes and sending appropriate commands to Winamp via IPC. 

The sound comes from the Windows mixer and not from the game's internal mixer. There are other projects which work way better and do much more, like [fh6-universal-radio](https://github.com/g0ldyy/fh6-universal-radio)
Also, there's no overlay that shows the currently playing track.

Tha app may work on Linux via Wine (haven't tested it).

When you map controller buttons to keyboard buttons with AntiMicroX, JoyToKey, or similar, be aware that these key strokes are "global", meaning that ANY open app in focus can receive them. So for example, if you have a text editor opened and you've mapped "space" to a button on your controller/wheel while the editor is in focus, it will physically insert a space at the cursor position!