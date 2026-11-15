-- ELAN9008 glass and pen. Same transform as the panel, so the nib stays
-- on the pixel under it. The output name is discovered at runtime.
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

local slate_output = ""
local slate_output_file = (os.getenv("HOME") or "") .. "/.local/state/omarchy/panel-output"
local slate_output_handle = io.open(slate_output_file, "r")
if slate_output_handle then
  slate_output = (slate_output_handle:read("*l") or ""):gsub("%s+", "")
  slate_output_handle:close()
end

local function slate_bind_digitizer(name)
  local spec = { name = name, transform = slate_transform }
  if slate_output ~= "" then
    spec.output = slate_output
  end
  hl.device(spec)
end

slate_bind_digitizer("elan9008:00-04f3:2ed7")
slate_bind_digitizer("elan9008:00-04f3:2ed7-stylus")

local slate_grass = (os.getenv("HOME") or "") .. "/.local/lib/hypr/libhyprgrass.so"
if hl.plugin and not hl.plugin.hyprgrass then
  local slate_grass_file = io.open(slate_grass, "r")
  if slate_grass_file then
    slate_grass_file:close()
    hl.plugin.load(slate_grass)
  end
end

if hl.plugin and hl.plugin.hyprgrass and hl.plugin.hyprgrass.bind then
  pcall(function()
    -- A reload runs this again. Unset first so the swipe does not stack.
    if hl.plugin.hyprgrass.gesture then
      for _ = 1, 8 do
        pcall(function()
          hl.plugin.hyprgrass.gesture({
            pattern = { kind = "swipe", fingers = 3, direction = "horizontal" },
            action = "unset",
          })
        end)
      end
    end
    hl.plugin.hyprgrass.gesture({
      pattern = { kind = "swipe", fingers = 3, direction = "horizontal" },
      action = "workspace",
    })
    hl.plugin.hyprgrass.bind({
      pattern = { kind = "edge", origin = "d", direction = "u" },
      action = hl.dsp.exec_cmd("cp2077-slate keyboard"),
    })
    hl.plugin.hyprgrass.bind({
      pattern = { kind = "tap", fingers = 3 },
      action = hl.dsp.exec_cmd("cp2077-slate lock"),
    })
  end)
end
