export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

ssh-add -l >/dev/null 2>&1
if [ $? -eq 2 ]; then
    rm -f "$SSH_AUTH_SOCK"
    ssh-agent -a "$SSH_AUTH_SOCK" >/dev/null
fi

if [ ! -s $XDG_RUNTIME_DIR/mpd/mpd.pid ]; then
    mpd >/dev/null 2>&1 && mpc -q repeat on
fi
