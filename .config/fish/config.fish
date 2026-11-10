set -g fish_greeting
fish_vi_key_bindings

# Created by `pipx` on 2023-04-21 02:48:00
fish_add_path ~/.local/bin

# Rust
fish_add_path ~/.cargo/bin

if test (uname) = Darwin
    # Postgres
    fish_add_path /Library/PostgreSQL/17/bin
    # Setting PATH for Python 3.12
    fish_add_path /Library/Frameworks/Python.framework/Versions/3.12/bin
    # Obsidian CLI
    fish_add_path /Applications/Obsidian.app/Contents/MacOS
    # Added by OrbStack: command-line tools and integration
    if test -f ~/.orbstack/shell/init2.fish
        source ~/.orbstack/shell/init2.fish 2>/dev/null || :
    end
end

set -x VISUAL nvim
set -x EDITOR $VISUAL
set -x FZF_DEFAULT_COMMAND 'rg --files --hidden'
set -x RIPGREP_CONFIG_PATH "$HOME/.config/rg/ripgreprc"
set -x ANSIBLE_ROLES_PATH ~/code/work/ansible-roles/

abbr -a gdh 'git diff HEAD^'
abbr -a gdft 'git -c diff.external=difft diff'
abbr -a gbv 'git branch -v --sort=-committerdate'
abbr -a gprv 'gh pr view --web'
abbr -a tl 'tmuxp load -y'
abbr -a opr 'op run --'
abbr -a oprn 'op run --no-masking --'
abbr -a myip 'ipconfig getifaddr en0'
abbr -a ipy 'uv run --with ipython ipython'
abbr -a mr 'mise run'
abbr -a x 'mise run'
abbr -a fx 'fnox exec'
abbr -a fxp 'fnox exec --profile prod -- mise run'
abbr -a fxb 'fnox exec --profile beta -- mise run'
abbr -a sgs 'fnox exec -- llm cmd'
abbr -a tsu 'tailscale up'
abbr -a tsd 'tailscale down'
abbr -a uvr 'uv run'
abbr -a lg lazygit
abbr -a db 'nvim +DBUI'
abbr -a wma 'workmux add -A'
abbr -a ecr env-config-run

function multicd
    echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
end
abbr --add dotdot --regex '^\.\.+$' --function multicd

function nnr -a agent
    nono run --allow-cwd --profile $agent -- $agent $argv[2..-1]
end

if test (uname) != Darwin
    alias fd=fdfind
end

if test -f ~/.config/fish/config.local.fish
    source ~/.config/fish/config.local.fish
end

zoxide init fish | source
starship init fish | source
env-config-shell fish | source
COMPLETE=fish jj | source

if status is-interactive
    atuin init fish --disable-up-arrow | source
    # Start tmux automatically if not already inside a tmux session
    if not set -q TMUX
        if tmux has-session
            tmux attach-session
        else
            tmux new-session
        end
    end
end
