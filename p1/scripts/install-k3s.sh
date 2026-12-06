K3S_VERSION=v1.37.3
K3S_DIRECTORY=/usr/local/bin/k3s
K3S_FILE=install.sh

apk add curl

# intall k3s - kubectl included
if [ ! -f "$K3S_FILE" ]; then
	curl -Lo $K3S_FILE https://get.k3s.io
	chmod +x $K3S_FILE
fi

# Add aliases
echo 'alias k=kubectl' >> /home/vagrant/.bashrc
# Source the updated bashrc
echo "source /home/vagrant/.bashrc" >> /home/vagrant/.bash_profile

