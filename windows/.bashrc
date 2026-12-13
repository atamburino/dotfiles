

complete -C C:\ProgramData\chocolatey\lib\terraform\tools\terraform.exe terraform.exe

# ls with colors
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'

# type a directory path without cd to navigate into it (makes ~ work alone)
shopt -s autocd

# Docker Compose
alias dup='docker compose up -d'
alias ddown='docker compose down'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlogs='docker compose logs -f'
alias dexec='docker compose exec'
alias dbuild='docker compose build'
alias drestart='docker compose restart'

# Oh My Posh prompt
eval "$(oh-my-posh init bash --config 'C:/Users/Andy/scoop/apps/oh-my-posh/current/themes/agnoster.omp.json')"

# Ensure agent CLI bins are always on PATH (agy / Antigravity)
export PATH="$PATH:/c/Users/Andy/bin"
export PATH="$PATH:/c/Users/Andy/AppData/Local/agy/bin"

# Neovim
alias vim='nvim'
alias vi='nvim'
