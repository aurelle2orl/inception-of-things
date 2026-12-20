set -e

K3S_SCRIPT=install.sh
RC_FILE=/home/vagrant/.bashrc

# Download k3s installation script
if [ ! -f "$K3S_SCRIPT" ]; then
    curl -Lo $K3S_SCRIPT https://get.k3s.io
    chmod +x $K3S_SCRIPT
fi

# Create and add write permission to k3s manifests directory
mkdir -p /var/lib/rancher/k3s/server/manifests
chmod 777 /var/lib/rancher/k3s/server/manifests

# Set aliases
touch $RC_FILE
if ! grep -q "# Aliases" $RC_FILE ; then
    echo "# Aliases" >> $RC_FILE
    echo "alias k=kubectl" >> $RC_FILE
	echo "complete -o default -F __start_kubectl k" >> $RC_FILE
    # source the updated bashrc
    echo "source $RC_FILE" >> /home/vagrant/.profile
fi
