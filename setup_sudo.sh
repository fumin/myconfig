#!/bin/bash

# Disable updates.
sudo mv /usr/bin/update-notifier /usr/bin/update-notifier-xxx
sudo mv /usr/bin/update-manager /usr/bin/update-manager-xxx
sudo snap refresh --hold

# Configure lxc.
sudo ln -s $PWD/apparmor_lxc_myprofile /etc/apparmor.d/lxc_myprofile
sudo install -d -o root -g root -m 0755 /var/lib/lxc_unpriv
sudo install -d -o "$USER" -g "$USER" -m 0700 /var/lib/lxc_unpriv/$USER
CONTAINER_ROOT_UID=$(awk -F: -v u="$USER" '$1 == u { print $2; exit }' /etc/subuid)
sudo setfacl -m u:${CONTAINER_ROOT_UID}:x /var/lib/lxc_unpriv/$USER

NFTABLES_PATH=/etc/nftables.conf
NFTABLES_CONF="include \"$PWD/nftables.conf\""
if ! grep -q -F -x "$NFTABLES_CONF" $NFTABLES_PATH; then
        echo $NFTABLES_CONF | sudo tee -a $NFTABLES_PATH > /dev/null
fi
