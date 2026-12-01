-- tmux
rex.bind("`>`", "pane.send_key", { key = "`" })
rex.bind("`>r", "client.config.reload")
rex.bind("`>c", "client.tab.new")
for digit = 1, 9 do
	rex.bind("`>" .. digit, "client.tab.goto", { index = digit })
end
-- Cmd+0 resets font size; use the backtick sequence for the last tab.
rex.bind("`>0", "client.tab.goto", { index = -1 })
rex.bind("`>s", "pane.split", { direction = "right" })
rex.bind("`>shift+s", "pane.split", { direction = "down" })
rex.bind("`>space", "session.switch")
rex.bind("`>n", "session.new")
rex.bind("alt+up", "pane.focus", { direction = "up" })
rex.bind("alt+down", "pane.focus", { direction = "down" })
rex.bind("`>h", "pane.focus", { direction = "left" })
rex.bind("`>j", "pane.focus", { direction = "down" })
rex.bind("`>k", "pane.focus", { direction = "up" })
rex.bind("`>l", "pane.focus", { direction = "right" })

rex.bind("`>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("`>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("`>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("`>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("`>alt+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("`>alt+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("`>alt+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("`>alt+l", "pane.resize", { amount = 5, direction = "right" })
rex.action({
	name = "close_pane_or_tab",
	title = "Close Pane or Tab",
	run = function(ctx)
		local session = assert(rex.session.view({}))
		for _, window in ipairs(session.windows or {}) do
			local panes, contains_target = 0, false
			for _, layer in ipairs(window.layers) do
				for _, block in ipairs(layer.blocks or {}) do
					panes = panes + 1
					contains_target = contains_target or block.block_id == ctx.block_id
				end
			end
			if contains_target then
				rex.client.queue(panes == 1 and "client.tab.close" or "pane.close")
				return
			end
		end
	end,
})
rex.bind("`>q", "close_pane_or_tab")

-- Resize mode
rex.mode("resize", { exclusive = true })
rex.bind("cmd+r", "client.mode.enter", { name = "resize" })

rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- Hold Shift for bigger horizontal steps.
rex.bind("resize/shift+h", "pane.resize", { direction = "left", amount = 15 })
rex.bind("resize/shift+l", "pane.resize", { direction = "right", amount = 15 })

rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")

require("open-project")
