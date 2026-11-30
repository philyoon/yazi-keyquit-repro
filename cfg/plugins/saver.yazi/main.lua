-- Saves state when the user quits.
return {
	setup = function()
		ps.sub("key-quit", function(body)
			local f = io.open(os.getenv("SAVER_LOG"), "a")
			f:write("saved\n")
			f:close()
			return body
		end)
	end,
}
