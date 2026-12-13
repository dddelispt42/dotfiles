# test -s /etc/zprofile && source "$_" || true
# Order matters: env.sh first (it sets ZDOTDIR, PATH, EDITOR, PAGER... which zshrc needs),
# then zshrc. env.sh is sourced here ONLY - never from zshrc or zprofile.
test -s $HOME/.config/shell/env.sh && source "$_" || true
test -s $ZDOTDIR/zshrc && source "$_" || true
