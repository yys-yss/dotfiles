hl.config({
    misc = { disable_hyprland_logo = true, disable_splash_rendering = true },
})

-- DP-3 runs 8-bit: don't auto-switch to HDR/wide gamut for fullscreen HDR video
hl.config({ render = { cm_auto_hdr = 0 } })
