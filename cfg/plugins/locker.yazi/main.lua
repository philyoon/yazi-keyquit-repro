-- Needs async cleanup before quitting: cancels the key quit, cleans up in a job, then quits.
return {
	setup = function()
		ps.sub("key-quit", function()
			ya.emit("plugin", { "locker" })
			return nil -- cancel
		end)
	end,
	entry = function()
		ya.sleep(0.2) -- async cleanup
		ya.emit("quit", {})
	end,
}
