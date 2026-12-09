export EDITOR=nano VISUAL=nano

# Keep the command surface compact and predictable.
alias ls='eza --group-directories-first'
alias ll='eza -Alh --git --no-user --no-time --group-directories-first'
alias la='eza -A --group-directories-first'
alias cat='bat'
alias g='git'
alias gs='git status -sb'
alias gd='git diff'
alias gl='git slog'
alias reload='source ~/.zshrc'
alias lt='eza --tree --git-ignore --icons --level=2'

# yazi: browse files; `y` returns you to the folder you were in when you quit
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
