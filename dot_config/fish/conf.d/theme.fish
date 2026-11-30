# Follow the desktop light/dark mode written by ~/.local/bin/theme.
# Checked before every prompt, so open shells switch on their next prompt.
function __theme_sync --on-event fish_prompt
    set -l mode dark
    if test -r ~/.local/state/theme
        read -l m < ~/.local/state/theme
        test "$m" = light; and set mode light
    end
    test "$mode" = "$__theme_applied"; and return
    set -g __theme_applied $mode
    source ~/.config/fish/colors-$mode.fish
end
