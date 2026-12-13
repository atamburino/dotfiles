# Hide the default welcome banner
set -g fish_greeting ""

# Minimal prompt: `~ ❯` (shows `~` for home, git branch when in a repo)
function fish_prompt
    set -l last_status $status
    functions -q __report_cwd_osc7; and __report_cwd_osc7
    set_color cyan
    echo -n (prompt_pwd)
    set_color brblack
    echo -n (fish_git_prompt)
    if test $last_status -eq 0
        set_color green
    else
        set_color red
    end
    echo -n ' ❯ '
    set_color normal
end

# Clean, Mac-like `ls` with icons via eza
if type -q eza
    alias ls="eza --icons --group-directories-first"
    alias ll="eza -la --icons --group-directories-first"
    alias la="eza -a --icons --group-directories-first"
    alias lt="eza --tree --level=2 --icons --group-directories-first"
end

# Shortcuts
alias cc="claude"
alias fresh="/c/Users/Andy/AppData/Local/Microsoft/WinGet/Packages/sinelaw.fresh-editor_Microsoft.Winget.Source_8wekyb3d8bbwe/fresh.exe"

# Neovim
alias vim="nvim"
alias vi="nvim"
