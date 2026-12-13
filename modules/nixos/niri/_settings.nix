_: let
  pointer = "capitaine-cursors";
in {
  environment = {
    CLUTTER_BACKEND = "wayland";
    DISPLAY = null;
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    SDL_VIDEODRIVER = "wayland";
    WLR_RENDERER = "vulkan";
    WLR_NO_HARDWARE_CURSORS = "1";
    QT_QPA_PLATFORMTHEME = "qt6ct";
    GTK_IM_MODULE = "simple";
    XDG_CURRENT_DESKTOP = "niri";
    XDG_SESSION_DESKTOP = "niri";
  };

  spawn-at-startup = [
    {argv = ["wl-paste" "--watch" "cliphist" "store"];}
    {argv = ["wl-paste" "--type" "text" "--watch" "cliphist" "store"];}
    {argv = ["noctalia"];}
    {argv = ["dbus-update-activation-environment" "--systemd" "--all"];}
  ];

  input = {
    keyboard.xkb.layout = "us";
    touchpad = {
      click-method = "clickfinger";
      dwt = true;
      dwtp = true;
      natural-scroll = true;
      scroll-method = "two-finger";
      tap = true;
      tap-button-map = "left-right-middle";
      middle-emulation = true;
      accel-profile = "adaptive";
    };
    focus-follows-mouse._props.max-scroll-amount = "90%";
    # These are flag nodes in Niri's KDL config, represented as empty nodes.
    warp-mouse-to-focus = [];
    workspace-auto-back-and-forth = [];
  };

  screenshot-path = "~/Pictures/Screenshots/Screenshot-from-%Y-%m-%d-%H-%M-%S.png";

  outputs = {
    "eDP-1" = {
      scale = 1.0;
      position = {
        x = 0;
        y = 0;
      };
    };
    "HDMI-A-1" = {
      mode = {
        width = 1920;
        height = 1080;
      };
      scale = 1.0;
      position = {
        x = 0;
        y = -1080;
      };
    };
  };

  overview = {
    workspace-shadow.off = [];
    backdrop-color = "transparent";
  };

  gestures.hot-corners = [];

  cursor = {
    size = 18;
    theme = pointer;
  };

  layout = {
    background-color = "transparent";
    focus-ring.off = [];
    border = {
      width = 2;
    };
    shadow.off = [];
    preset-column-widths._children = [
      {proportion = 0.25;}
      {proportion = 0.5;}
      {proportion = 0.75;}
      {proportion = 1.0;}
    ];
    default-column-width.proportion = 0.5;
    always-center-single-column = true;
    gaps = 6;
    struts = {
      left = 0;
      right = 0;
      top = 0;
      bottom = 0;
    };
    tab-indicator = {
      hide-when-single-tab = true;
      place-within-column = true;
      position = "left";
      corner-radius = 20.0;
      gap = -12.0;
      gaps-between-tabs = 10.0;
      width = 4.0;
      length.total-proportion = 0.1;
    };
  };

  prefer-no-csd = true;
  hotkey-overlay.skip-at-startup = true;
}
