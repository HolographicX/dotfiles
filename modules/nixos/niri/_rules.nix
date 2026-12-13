{
  window-rule = [
    {
      geometry-corner-radius = {
        top-left = 20.0;
        top-right = 20.0;
        bottom-right = 20.0;
        bottom-left = 20.0;
      };
      clip-to-geometry = true;
      draw-border-with-background = false;
    }
    {
      match = map (attrs: {_props = attrs;}) [{is-floating = true;}];
      shadow.on = [];
    }
    {
      match = map (attrs: {_props = attrs;}) [{is-window-cast-target = true;}];
      focus-ring = {
        active = {color = "#f38ba8";};
        inactive = {color = "#7d0d2d";};
      };
      border.inactive = {color = "#7d0d2d";};
      shadow.color = "#7d0d2d70";
      tab-indicator = {
        active = {color = "#f38ba8";};
        inactive = {color = "#7d0d2d";};
      };
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "org.telegram.desktop";}];
      block-out-from = "screencast";
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "app.drey.PaperPlane";}];
      block-out-from = "screencast";
    }
    {
      match = map (attrs: {_props = attrs;}) [
        {app-id = "zen";}
        {app-id = "helium";}
        {app-id = "firefox";}
        {app-id = "chromium-browser";}
        {app-id = "xdg-desktop-portal-gtk";}
      ];
      scroll-factor = 0.9;
    }
    {
      match = map (attrs: {_props = attrs;}) [
        {app-id = "zen";}
        {app-id = "helium";}
        {app-id = "firefox";}
        {app-id = "chromium-browser";}
        {app-id = "edge";}
      ];
      open-maximized = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "^Picture-in-Picture$";}];
      open-floating = true;
      default-floating-position = {
        x = 32;
        y = 32;
        relative-to = "bottom-right";
      };
      default-column-width.fixed = 480;
      default-window-height.fixed = 270;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "Discord Popout";}];
      open-floating = true;
      default-floating-position = {
        x = 32;
        y = 32;
        relative-to = "bottom-right";
      };
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "pavucontrol";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "pavucontrol-qt";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "com.saivert.pwvucontrol";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "io.github.fsobolev.Cavalier";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "dialog";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "popup";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "task_dialog";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "gcr-prompter";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "file-roller";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "org.gnome.FileRoller";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "nm-connection-editor";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "blueman-manager";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "xdg-desktop-portal-gtk";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "org.kde.polkit-kde-authentication-agent-1";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "swayimg";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "pinentry";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "Progress";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "File Operations";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "Confirm";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{title = "Error";}];
      open-floating = true;
    }
    {
      match = map (attrs: {_props = attrs;}) [{app-id = "io.github.didley.CamOverla";}];
      open-floating = true;
      open-on-output = "HDMI-A-1";
      default-window-height.fixed = 370;
      default-column-width.fixed = 280;
      default-floating-position = {
        x = 15;
        y = 402;
        relative-to = "bottom-left";
      };
    }
  ];

  layer-rule = [
    {
      match = map (attrs: {_props = attrs;}) [{namespace = "^noctalia-wallpaper*";}];
      place-within-backdrop = true;
    }
  ];
}
