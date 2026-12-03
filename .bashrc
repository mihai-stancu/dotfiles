source /etc/bash.bashrc
source ~/.bash_aliases
source ~/.bash_completions
source ~/.bash_env

# =============================================================== #
# Settings
# --------------------------------------------------------------- #

umask 0002

ulimit -S -c 0      # Don't want coredumps.
set -o notify
set +o noclobber
set -o ignoreeof

# Enable options:
shopt -s cdspell
shopt -s cdable_vars
shopt -s checkhash
shopt -s checkwinsize
shopt -s sourcepath
shopt -s no_empty_cmd_completion
shopt -s cmdhist
shopt -s histappend histreedit histverify
shopt -s extglob       # Necessary for programmable completion.

# Disable options:
shopt -u mailwarn
unset MAILCHECK        # Don't want my shell to warn me of incoming mail.

# =============================================================== #


[[ ! $- =~ "i" ]] && return

test -r "~/.dir_colors" && eval $(dircolors ~/.dir_colors)
PROMPT_COMMAND="history -a${PROMPT_COMMAND:+;$PROMPT_COMMAND}";
eval "$(starship init bash)";

[[ -f ~/Dropbox/docs/motd.md ]] && shuf -n1 ~/Dropbox/docs/motd.md

# Flyline - enhanced Bash experience
if [ -f /usr/local/bin/libflyline.so ]; then
	enable -f /usr/local/bin/libflyline.so flyline
	flyline mouse --mode disabled
	flyline suggestions --auto-suggest false
fi

