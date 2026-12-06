K3S_SCRIPT=install.sh
RC_FILE=/home/vagrant/.ashrc

# install dependencies
apk add curl iptables nftables

# download k3s installation script
if [ ! -f "$K3S_SCRIPT" ]; then
	curl -Lo $K3S_SCRIPT https://get.k3s.io
	chmod +x $K3S_SCRIPT
fi

# set aliases 
touch $RC_FILE
if ! grep -q "# Aliases" $RC_FILE ; then
	echo "# Aliases" >> $RC_FILE
	echo "alias k=kubectl" >> $RC_FILE
	# source the updated bashrc
	echo "source $RC_FILE" >> /home/vagrant/.profile
fi

