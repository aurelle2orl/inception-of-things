https://developer.hashicorp.com/vagrant/docs/boxes/base

HashiCorp Cloud Platform deprecates end of 2026 so we need to create our own box

The vagrant command is enough for packing if we don't need to reproduce boxes often
> vagrant package

RAM ~512 MB, disk ~8 GB -- minimal setup for default setup as its configurable in the Vagrantfile

alpine-virt-3.25.0-x86_64.iso

on first launch, the livecd login is passwordless root

# Packing Setup (always as root)
## setup-alpine command
- create vagrant user with password vagrant
- hostname must have no periods (.) character (short vs full hostnames -- hostname -f issue with vagrant)
- root password must also be vagrant (but no necessary, just a convention for public boxes)
- add the community package when asked for the mirror repos (important to install sudo later)

## Peripherals (Audio, USB, etc.)
Disable any non-necessary hardware in a base box such as audio and USB controllers. These are generally unnecessary for Vagrant usage and, again, can be easily added via the Vagrantfile in most cases.

## SSH
### Add Vagrant insecure keys to the authorized_keys + the right permissions and group (from tutorial)
Vagrant uses insecure ssh keys for logging into the box on first launch, but it'll then replace them with new randomly generated keys
```
mkdir -p /home/vagrant/.ssh && chmod 700 /home/vagrant/.ssh
wget -O /home/vagrant/.ssh/authorized_keys \
  https://raw.githubusercontent.com/hashicorp/vagrant/main/keys/vagrant.pub
chmod 600 /home/vagrant/.ssh/authorized_keys
chown -R vagrant:vagrant /home/vagrant/.ssh
```

### Set UseDNS to no (from tutorial)
> sed -i 's/^#\?UseDNS.*/UseDNS no/' /etc/ssh/sshd_config

## Password-less Sudo
If the setup-alpine part was greatly followed, the community repo must be added to the apk repos
> apk add sudo

using visudo command, add
> vagrant ALL=(ALL) NOPASSWD: ALL
at the end of the file

then
> visudo -c
to check if the parsing is all good.

## Clean the VM
ssh host keys -- will regenerate on first launch too (not related to the insecure keys of Vagrant, just openssh's machine identity)
> rm -f /etc/ssh/ssh_host_*

logs
> rm -rf /var/log/* /var/log/.*

DHCP config to get a fresh assigned ip
> rm -f /var/lib/udhcpc/* /tmp/udhcpc.

apk's cache
> rm -rf /var/cache/apk/*

shell history
> rm /home/vagrant/.ash_history

Set marked available blocks (freed blocks) to zeros for optimized compression, then sync to physically write the zeros before powering off
`
dd if=/dev/zero of=/EMPTY bs=1M 2>/dev/null; rm -f /EMPTY
sync
`

# Packing
https://developer.hashicorp.com/vagrant/docs/providers/virtualbox/boxes
## vagrant package command (virtual box hashicorp packing tutorial)
> vagrant package --base "virtual box vm name" --output "box name.box"

## add box
> vagrant box add --name box-name /box/path

# Box informations
## Vagrantfile
```
# Necessary for Alpine as it only has ash or /bin/sh
config.ssh.shell = "/bin/sh"
```
