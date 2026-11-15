-- Flow Z13 panel only. The description matches that glass.
-- Rate comes from the power script's display-hz file. Scale stays auto.
-- Do not write an output name or a scale number in here.
local slate_hz = "120"
local slate_rate_file = (os.getenv("HOME") or "") .. "/.local/state/omarchy/display-hz"
local slate_rate = io.open(slate_rate_file, "r")
if slate_rate then
  local value = slate_rate:read("*l")
  slate_rate:close()
  if value == "60" or value == "120" then
    slate_hz = value
  end
end

local slate_transform = 0
local slate_transform_file = (os.getenv("HOME") or "") .. "/.local/state/omarchy/panel-transform"
local slate_transform_handle = io.open(slate_transform_file, "r")
if slate_transform_handle then
  local value = tonumber(slate_transform_handle:read("*l"))
  slate_transform_handle:close()
  if value and value >= 0 and value <= 3 then
    slate_transform = value
  end
end

hl.monitor({
  output = "desc:Sharp Corporation LQ134N1JW54",
  mode = "1920x1200@" .. slate_hz,
  position = "auto",
  scale = "auto",
  transform = slate_transform,
})
