-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

local omarchy_gdk_scale = 1
hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- Laptop display (hiDPI), bottom-aligned with the external monitors.
-- Logical size at scale 1.6: 1600x1000, so y=440 aligns its bottom (1440) with the externals.
hl.monitor({ output = "desc:LG Display 0x0695", mode = "2560x1600@60", position = "0x440", scale = 1.6 })

-- External monitors, matched by EDID description so the layout is restored on replug.
-- Layout (left to right): laptop, Acer 0x85103EEC, Acer 0x8440D9D0.
-- NOTE: Dell WD19DC dock max is dual QHD@60 over MST; @144 exceeds DP bandwidth
-- and wedges the MST hub (i915 "Failed to get ACT", atomic TEST_ONLY EINVAL).
hl.monitor({ output = "desc:Acer Technologies VG271U 0x85103EEC", mode = "2560x1440@60", position = "1600x0", scale = 1 })
hl.monitor({ output = "desc:Acer Technologies VG271U 0x8440D9D0", mode = "2560x1440@60", position = "4160x0", scale = 1 })