hl.config({
  input = {
    kb_layout  = "kr",
    kb_variant = "",
    kb_model   = "",
    kb_options = "korean:ralt_hangul,rctrl_hanja",
    kb_rules   = "",
    accel_profile = "flat",

    follow_mouse = 1,
    sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

    touchpad = {
      natural_scroll = true,
      disable_while_typing = true,
    },
  },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})
