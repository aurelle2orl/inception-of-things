# Vagrant

Tool to build development environment with workflows

```
vagrant up
```

> [!NOTE]
> boxes: base image of virtual machine
> The format is `.box`

```jsx
$ vagrant global-status
```

## Errors

### port collision

https://github.com/hashicorp/vagrant/issues/13845

> [!CAUTION]
> config.vm.network :forwarded_port, guest: 22, host: 1234
> 
> To fix this, modify your current project's Vagrantfile to use another
> port. Example, where '1234' would be replaced by a unique host port:
> 
> Vagrant cannot forward the specified ports on this VM, since they
> would collide with some other application that is already listening
> on these ports. The forwarded port to 2525 is already in use
> on the host machine.

- Source: https://stackoverflow.com/questions/24127852/vagrant-cannot-forward-the-specified-ports-on-this-vm

- Port used in box Vagrantfile collide with the vagrantfile

    ```jsx
    $ vi ~/.vagrant.d/boxes/bento-VAGRANTSLASH-ubuntu-24.04/202510.26.0/amd64/virtualbox/Vagrantfile
    # then set port explicitly

    $ vagrant reload
    ```

- set this in Vagrantfile for both box and your directory (`id`, `auto_correct` are necessary)

    ```markup
    config.vm.network :forwarded_port, guest: 22, host: 4242, id: "ssh", auto_corrct: true
    ```

- ~/.vagrant.d/boxes/bento-VAGRANTSLASH-ubuntu-24.04/202510.26.0/amd64/virtualbox/Vagrantfile

    ```bash
    # The contents below were provided by the Packer Vagrant post-processor

    Vagrant.configure("2") do |config|
      config.vm.base_mac = "080027F8C2EB"
      config.vm.network :forwarded_port, guest: 8001, host: 4242, id: "ssh", auto_correct: true
    end

    # The contents below (if any) are custom contents provided by the
    # Packer template during image build.
    ```

- Vagrantfile

    ```bash
    Vagrant.configure("2") do |config|

      config.vm.box = "bento/ubuntu-24.04"
      config.vm.box_version = "202510.26.0"

      config.vm.network :forwarded_port, guest: 22, host: 2525, id: "ssh", auto_correct: true
    end

    ```