# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
# if [ -d ~/.bashrc.d ]; then
#     for rc in ~/.bashrc.d/*; do
#         if [ -f "$rc" ]; then
#             . "$rc"
#         fi
#     done
# fi
# unset rc

addToPathFront() {
        if [[ -d "$1" && ":$PATH:" != *":$1:"* ]]; then
            export PATH="$1${PATH:+:$PATH}"
        fi
}

addToPathFront "$HOME/.local/bin"

if command -v nvim >/dev/null 2>&1; then
    alias vim='nvim'
fi
