#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# something about lib32-bulkan-icd-loader optimisation
export RADV_PERFTEST=aco
export TERMINAL=kitty
export EDITOR=nvim

#test
export AF_OPENCL_DEFAULT_DEVICE=1

alias bmod="nvim ~/.bashrc"
alias r="source ~/.bashrc"

# export PATH="$HOME/bin:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/go/bin:$PATH"
# not needed cause symlink vv
# export PATH="$HOME/.local/bin/zen-browser/:$PATH"

for dir in "$HOME/bin" "$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/go/bin" "$HOME/Music"; do
	[[ -d "$dir" && ":$PATH:" != *":$dir:"* ]] && PATH="$dir:$PATH"
done
export PATH

# Allow q for cd and quit
# Source LF Configuration (With Error Handling)
if [[ -f ~/.config/lf/lf.bash ]]; then
	if ! source ~/.config/lf/lf.bash; then
		echo "⚠️ Warning: Failed to source ~/.config/lf/lf.bash"
	fi
else
	echo "⚠️ Warning: LF config file not found: ~/.config/lf/lf.bash"
	echo "Try doing the ./install_lf"
fi
