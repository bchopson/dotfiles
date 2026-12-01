local function pick_project()
	local base = os.getenv("HOME") .. "/code/work"
	local result = assert(rex.exec({
		"find", base, "-mindepth", "2", "-maxdepth", "2",
		"-type", "f", "-name", "rex.lua", "-print0",
	}))
	assert(result.ok, result.stderr)

	local items = {}
	for path in result.stdout:gmatch("([^%z]+)%z") do
		local root = path:match("^(.*)/rex%.lua$")
		items[#items + 1] = {
			id = root,
			title = root:match("[^/]+$"),
			subtitle = "~/code/work/" .. root:sub(#base + 2),
			icon = "folder",
		}
	end
	table.sort(items, function(a, b) return a.title < b.title end)
	assert(#items > 0, "No rex.lua files found in projects under " .. base)

	return rex.ui.pick({
		title = "Open Project",
		placeholder = "Filter projects…",
		items = items,
	})
end

local function open_project(root)
	assert(root:sub(1, 1) == "/", "Use an absolute project path")
	local path = root .. "/rex.lua"
	local spec = assert(loadfile(path))()
	assert(type(spec) == "table" and type(spec.label) == "string" and spec.label ~= "",
		path .. " must define a session label")
	for _, session in ipairs(assert(rex.call("session.list")).sessions or {}) do
		if session.label == spec.label then
			return session
		end
	end

	assert(type(spec.tabs) == "table" and #spec.tabs > 0, path .. " must define at least one tab")
	local windows = {}
	for i, tab in ipairs(spec.tabs) do
		windows[i] = {
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				options = { cwd = root, initial_input = tab.initial_input },
			}),
		}
	end
	return assert(rex.call("session.create", { label = spec.label, initial_windows = windows }))
end

rex.action({
	name = "open_project",
	title = "Open Project…",
	category = "Projects",
	args = { root = "string?" },
	run = function(ctx, args)
		local root = args.root
		if not root then
			local reason
			root, reason = pick_project()
			if reason == "cancelled" then return end
			assert(root, "Could not pick a project: " .. tostring(reason))
		end

		local session = open_project(root)
		if ctx.client_id then
			rex.client.queue("session.select", { session_id = session.session_id })
		end
		return session
	end,
})

if rex.args then
	assert(rex.args.root, 'Pass root="$PWD" from the project directory')
	return rex.invoke("open_project", rex.args)
end
