K3S_VERSION=v1.37.3
K3S_DIRECTORY=/usr/local/bin/k3s
K3S_FILE=install.sh

if [ ! -d "$K3S_DIRECTORY" ]; then
	sudo curl -Lo $K3S_DIRECTORY https://github.com/k3s-io/k3s/releases/download/{$K3S_VERSION}%2Bk3s1/k3s
	sudo chmod +x $K3S_DIRECTORY
fi

# intall k3s - kubectl included
if [ ! -f "$K3S_FILE" ]; then
	curl -Lo $K3S_FILE https://get.k3s.io
	chmod +x $K3S_FILE
fi

# Add aliases
echo 'alias k=kubectl' >> /home/vagrant/.bashrc
# Source the updated bashrc
echo "source /home/vagrant/.bashrc" >> /home/vagrant/.bash_profile

