{ ... }:
{
  flake.modules.homeManager.cosmic =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        brightnessctl
        wireplumber
      ];

      programs.kitty.enable = true;

      xdg.configFile = {
        # Custom keyboard shortcuts (merged on top of COSMIC defaults)
        # Defaults already cover:
        #   Super+Q -> Close, Super+B -> WebBrowser, Super+F -> HomeFolder,
        #   Super+1..9 / Super+Shift+1..9 -> Workspace / MoveToWorkspace,
        #   Super+Tab / Alt+Tab / Alt+Shift+Tab -> WindowSwitcher(Previous),
        #   XF86Audio* / XF86MonBrightness* -> Volume/Mute/Brightness
        "cosmic/com.system76.CosmicSettings.Shortcuts/v1/custom" = {
          force = true;
          text = ''
            {
                (modifiers: [Super], key: "Return"): System(Terminal),
                (modifiers: [Super, Shift], key: "f"): Fullscreen,
                (modifiers: [Super], key: "d"): System(Launcher),
                (modifiers: [Super], key: "s"): System(WorkspaceOverview),
                (modifiers: [Super], key: "x"): ToggleWindowFloating,
                (modifiers: [Super, Shift], key: "e"): System(PowerOff),
                (modifiers: [Super], key: "Right"): NextWorkspace,
                (modifiers: [Super], key: "Left"): PreviousWorkspace,
            }
          '';
        };

        # Override default apps launched by COSMIC system actions
        "cosmic/com.system76.CosmicSettings.Shortcuts/v1/system_actions" = {
          force = true;
          text = ''
            {
                Terminal: "kitty",
                WebBrowser: "firefox",
                HomeFolder: "cosmic-files",
            }
          '';
        };

        # Enable auto-tiling by default (toggle anytime with Super+Y, float window with Super+X)
        "cosmic/com.system76.CosmicComp/v1/autotile" = {
          force = true;
          text = ''
            true
          '';
        };

        # Horizontal workspaces to match Super+Left / Super+Right navigation
        "cosmic/com.system76.CosmicComp/v1/workspaces" = {
          force = true;
          text = ''
            (
                workspace_mode: OutputBound,
                workspace_layout: Horizontal,
                action_on_typing: None,
                workspace_wraparound: true,
            )
          '';
        };

        "cosmic/com.system76.CosmicComp/v1/xkb_config" = {
          force = true;
          text = ''
            (
                rules: "",
                model: "",
                layout: "us",
                variant: "euro",
                options: None,
                repeat_delay: 600,
                repeat_rate: 25,
            )
          '';
        };

        # Flat pointer acceleration profile with 0 sensitivity
        "cosmic/com.system76.CosmicComp/v1/input_default" = {
          force = true;
          text = ''
            (
                state: Enabled,
                acceleration: Some((
                    profile: Some(Flat),
                    speed: 0.0,
                )),
            )
          '';
        };

        # Touchpad settings: natural scrolling enabled, disable-while-typing disabled
        "cosmic/com.system76.CosmicComp/v1/input_touchpad" = {
          force = true;
          text = ''
            (
                state: Enabled,
                click_method: Some(Clickfinger),
                disable_while_typing: Some(false),
                scroll_config: Some((
                    method: Some(TwoFinger),
                    natural_scroll: Some(true),
                    scroll_button: None,
                    scroll_factor: None,
                )),
                tap_config: Some((
                    enabled: true,
                    button_map: Some(LeftRightMiddle),
                    drag: true,
                    drag_lock: false,
                )),
            )
          '';
        };
      };

      home.sessionVariables.NIXOS_OZONE_WL = "1";
    };
}
