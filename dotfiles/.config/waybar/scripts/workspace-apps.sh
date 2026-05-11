#!/usr/bin/env bash

current_workspace=$(hyprctl activeworkspace -j | jq '.id')
active_window=$(hyprctl activewindow -j | jq -r '.address')

icons=$(
  hyprctl clients -j | jq -r \
    --argjson ws "$current_workspace" \
    --arg active "$active_window" '
      [.[] | select(.workspace.id == $ws)] |
      map(
        (
          if (.class | test("(?i)brave|chrome|chromium|firefox")) then "󰖟"
          elif (.class | test("(?i)kitty|alacritty|wezterm|terminal")) then ""
          elif (.class | test("(?i)code|cursor")) then "󰨞"
          elif (.class | test("(?i)nautilus|thunar|dolphin")) then ""
          elif (.class | test("(?i)git")) then ""
          elif (.class | test("(?i)obsidian|org.gnome.TextEditor")) then "󱓧"
          elif (.class | test("(?i)discord")) then ""
          else ""
          end
        ) as $icon |

        if .address == $active
        then "<span foreground=\"#ff1100\">"+$icon+"</span>"
        else "<span foreground=\"#22d3ee\">"+$icon+"</span>"
        end
      ) |
      join("  ")
    '
)

jq -nc --arg text "$icons" \
  '{text: $text, tooltip: false, markup: true}'