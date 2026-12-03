export LC_ALL=en_US.UTF-8

export GOPATH=$HOME/.local/go
export PATH=$PATH:/usr/local/go/bin:$GOPATH/bin
# Set the BROWSER environment so that `go tool pprof -web` uses our browser instead of the default chrome.
export BROWSER=/usr/local/firefox/firefox
export PATH=$PATH:$HOME/.local/monero-cli

alias pbcopy='xclip -selection clipboard'
alias pbpaste='xclip -selection clipboard -o'

open() {
        FINDER="gio open"
        if type explorer.exe > /dev/null 2>&1; then
                FINDER=explorer.exe
        fi

        # Remove process start/stop notifications by running command in a subshell.
        # This is done by wrapping command with parenthesis.
        ($FINDER $1 &)
}

lxcattach() {
	NAME=$1
	IS_RUNNING=$(lxc-ls --running -1 | grep $NAME)
	if [ -z $IS_RUNNING ]; then
		lxc-unpriv-start -n $NAME
	fi
	lxc-wait -n $NAME -s RUNNING

	lxc-unpriv-attach -n $NAME -- su -l ubuntu
	# Below is for the case where are not using the lxc-default-with-nesting
	# apparmor profile. In this case, logind does not run.
	# lxc-unpriv-attach -n $NAME -- runuser -u ubuntu -- bash -lc 'cd ~ && exec bash -l'
}

lxccp() {
	INSRC=$1
	IFS="/" read -r CONTAINER SRCPATH <<< $INSRC
	SRC=/var/lib/lxc_unpriv/$USER/$CONTAINER/rootfs/home/ubuntu/$SRCPATH
	sudo cp -r $SRC .
	sudo chown -R $USER $(basename $SRCPATH)
}

# Fix no sound.
# https://bugs.launchpad.net/ubuntu/+source/linux-oem-osp1/+bug/1864061/
# /etc/modprobe.d/alsa-base.conf
# options snd-hda-intel dmic_detect=0

# yt-dlp for downloading Youtube.
ayt-dlp () {
	yt-dlp -f "bv[height<=720]+ba/b[height<=720]" -o "%(id)s.%(ext)s" $1
}

# Shortcut to activate python's virtual environment.
avp () {
	source .venv/bin/activate
}
