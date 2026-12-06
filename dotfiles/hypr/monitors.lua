-- Samsung Odyssey G61SH. HDR10 / BT.2020, peak ~400 nits from EDID.
-- dms/outputs.lua is loaded later and wins for DP-1; keep this in sync so a
-- port change still lands on 10-bit HDR.
hl.monitor({
  output             = "desc:Samsung Electric Company Odyssey G61SH HNAL301050",
  mode               = "2560x1440@239.76",
  position           = "1920x0",
  scale              = 1,
  vrr                = 1,
  bitdepth           = 10,
  cm                 = "hdr",
  -- supports_hdr       = 1,
  -- supports_wide_color = 1,
  max_luminance      = 400,
  max_avg_luminance  = 200,
})

--Acer
hl.monitor({
  output    = "desc:Acer Technologies Acer XB241H #ASMZPaMPfFDd",
  mode      = "1920x1080@143.98",
  position  = "-1080x-300",
  scale     = 1,
  transform = 1,
  vrr       = 1,
})

--LG
hl.monitor({
  output   = "desc:LG Electronics LG TV 0x01010101",
  mode     = "1920x1080@60",
  position = "-3000x-600",
  scale    = 1,
})

--Catch-all
hl.monitor({
  output   = "",
  mode     = "preferred",
  position = "auto",
  scale    = 1,
})

hl.config({
  cursor = {
    default_monitor = "desc:Samsung Electric Company Odyssey G61SH HNAL301050",
  },
})
