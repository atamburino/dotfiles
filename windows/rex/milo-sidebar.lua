-- Milo sidebar: Outline to the left of this pane with History under it.
-- Loaded from init.lua; the palette command is "Milo: Open Sidebar".

local MILO = "C:/Users/Andy/AppData/Local/Programs/Milo/milo.exe"
local TERMINAL = "com.superlogical.terminal"

local function cwd(ctx)
  if ctx.block_id == nil then return nil end
  local info = rex.block.call(TERMINAL, "process", { block_id = ctx.block_id })
  if type(info) == "table" and type(info.foreground) == "table"
    and type(info.foreground.cwd) == "string" and info.foreground.cwd ~= "" then
    return info.foreground.cwd
  end
  return nil
end

-- Runs `rex split` and returns the new block's id, or nil and why.
local function split(ctx, anchor, direction, ratio, dir, subcommand)
  local argv = { "rex", "split", "-b", anchor, "--split=" .. direction, "--ratio", tostring(ratio),
    "--focus=false", "--env", "MILO_TELEMETRY=0", "--json" }
  if dir ~= nil then
    argv[#argv + 1] = "-c"
    argv[#argv + 1] = dir
  end
  for _, part in ipairs({ "--", MILO, subcommand }) do argv[#argv + 1] = part end
  local result = rex.exec(argv, { env = { REX_SESSION = ctx.session_id or "" }, timeout = 15 })
  if result == nil or not result.ok then
    return nil, (result and result.stderr) or "rex split failed"
  end
  local ok, value = pcall(rex.json.decode, result.stdout or "")
  if not ok or type(value) ~= "table" or type(value.block_ids) ~= "table" then
    return nil, "couldn't read the new pane's id"
  end
  return value.block_ids[1]
end

rex.action{
  name = "milo_sidebar",
  title = "Milo: Open Sidebar",
  description = "Open Milo's file tree beside this pane, with its commit history below it.",
  category = "Milo",
  keywords = "milo sidebar outline history git changes file tree commits",
  run = function(ctx)
    if ctx.block_id == nil then error("milo: no pane to open the sidebar beside", 0) end
    local dir = cwd(ctx)
    local outline, err = split(ctx, ctx.block_id, "left", 40, dir, "outline")
    if outline == nil then error("milo: " .. tostring(err), 0) end
    local history, err2 = split(ctx, outline, "below", 40, dir, "history")
    if history == nil then error("milo: " .. tostring(err2), 0) end
    -- `rex split --ratio` is ignored by this Rex build, so set the borders
    -- afterwards: a thin sidebar, and Outline taller than History.
    local session = ctx.session_id
    pcall(rex.call, "session.resize_pane", { session_id = session, direction = "horizontal",
      before_block_id = outline, after_block_id = ctx.block_id, ratio = 0.22 })
    pcall(rex.call, "session.resize_pane", { session_id = session, direction = "vertical",
      before_block_id = outline, after_block_id = history, ratio = 0.6 })
  end,
}
