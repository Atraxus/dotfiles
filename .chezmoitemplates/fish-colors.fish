{{- /* Dark: the Nord-style colors from the old fish_frozen_theme. Light: pastel. */ -}}
{{- if eq .mode "dark" -}}
set -g fish_color_autosuggestion 4c566a
set -g fish_color_command 88c0d0
set -g fish_color_comment 4c566a --italics
set -g fish_color_cwd 5e81ac
set -g fish_color_cwd_root bf616a
set -g fish_color_end 81a1c1
set -g fish_color_error bf616a
set -g fish_color_escape ebcb8b
set -g fish_color_history_current e5e9f0 --bold
set -g fish_color_host a3be8c
set -g fish_color_host_remote ebcb8b
set -g fish_color_keyword 81a1c1
set -g fish_color_operator 81a1c1
set -g fish_color_option 8fbcbb
set -g fish_color_param d8dee9
set -g fish_color_quote a3be8c
set -g fish_color_redirection b48ead --bold
set -g fish_color_search_match --bold --background=434c5e
set -g fish_color_selection d8dee9 --bold --background=434c5e
set -g fish_color_status bf616a
set -g fish_color_user a3be8c
set -g fish_pager_color_completion e5e9f0
set -g fish_pager_color_description ebcb8b --italics
set -g fish_pager_color_progress 3b4252 --bold --background=d08770
set -g fish_pager_color_selected_background --background=434c5e
{{- else -}}
set -g fish_color_autosuggestion a99db0
set -g fish_color_command 3a8590
set -g fish_color_comment a99db0 --italics
set -g fish_color_cwd 4a72a8
set -g fish_color_cwd_root c0566f
set -g fish_color_end 9a5fa0
set -g fish_color_error c0566f
set -g fish_color_escape 94681e
set -g fish_color_history_current 4b3f55 --bold
set -g fish_color_host 3f7a5a
set -g fish_color_host_remote 94681e
set -g fish_color_keyword 9a5fa0
set -g fish_color_operator 9a5fa0
set -g fish_color_option 3a8590
set -g fish_color_param 4b3f55
set -g fish_color_quote 3f7a5a
set -g fish_color_redirection b4637a --bold
set -g fish_color_search_match --bold --background=ead7e1
set -g fish_color_selection 4b3f55 --bold --background=ead7e1
set -g fish_color_status c0566f
set -g fish_color_user 3f7a5a
set -g fish_pager_color_completion 4b3f55
set -g fish_pager_color_description 94681e --italics
set -g fish_pager_color_progress fbf6f2 --bold --background=c4728f
set -g fish_pager_color_selected_background --background=ead7e1
{{- end }}
