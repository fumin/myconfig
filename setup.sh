#!/bin/bash

FIREFOX_PROFILE=

./setup_sudo.sh

ln -s $PWD/bashrc $HOME/.mybash
ln -s $PWD/vimrc $HOME/.vimrc
ln -s $PWD/fonts.conf $HOME/.config/fontconfig/fonts.conf
# Setup executables
for FNAME in `ls $PWD/bin`; do
	ln -s $PWD/bin/$FNAME $HOME/.local/bin/$FNAME
done
# Set icons for apps.
for FNAME in `ls $PWD/appdesktops`; do
	ln -s $PWD/appdesktops/$FNAME $HOME/.local/share/applications/$FNAME
done
# Setup autostart.
mkdir -p $HOME/.config/autostart
for FNAME in `ls $PWD/autostart`; do
	ln -s $PWD/autostart/$FNAME $HOME/.config/autostart/$FNAME
done

# Lxc.
# Configure /etc/lxc/lxc-usernet.
LXC_NET_PATH=/etc/lxc/lxc-usernet
LXC_NET_CONF="$(id -un) veth lxcbr0 10"
if ! grep -q -F -x "$LXC_NET_CONF" $LXC_NET_PATH; then
	echo $LXC_NET_CONF | sudo tee -a $LXC_NET_PATH > /dev/null
fi
# Configure ~/.config/lxc/lxc.conf
LXC_USER_PATH=$HOME/.config/lxc/lxc.conf
LXC_USER_CONF="lxc.lxcpath = /var/lib/lxc_unpriv/$USER"
if ! grep -q -F -x "$LXC_USER_CONF" $LXC_USER_PATH; then
	echo $LXC_USER_CONF | tee -a $LXC_USER_PATH > /dev/null
fi
# Setup our local config.
mkdir -p $HOME/.config/lxc
ln -s $PWD/lxc.conf $HOME/.config/lxc/default.conf

# Firefox.
if [[ -n $FIREFOX_PROFILE ]]; then
	mkdir -p $FIREFOX_PROFILE/chrome
	ln -s $PWD/firefox/userChrome.css $FIREFOX_PROFILE/chrome/userChrome.css
	ln -s $PWD/firefox/userContent.css $FIREFOX_PROFILE/chrome/userContent.css
fi
ln -s $PWD/firefox/distribution/policies.json $HOME/.local/firefox/distribution/policies.json
