# Inception of Things

## Contents

### p1 - Partie 1 : K3s et Vagrant
- Vagrantfile

```
$ vagrant up
```
```
$ vagrant ssh mfunyuS
mfunyuS:~$ k get nodes -o wide
NAME       STATUS   ROLES           AGE     VERSION        INTERNAL-IP      EXTERNAL-IP   OS-IMAGE             KERNEL-VERSION         CONTAINER-RUNTIME
mfunyus    Ready    control-plane   2m40s   v1.37.3+k3s1   192.168.56.110   <none>        Alpine Linux v3.25   7.3.7-1-virt (amd64)   containerd://2.3.7-k3s1
mfunyusw   Ready    <none>          114s    v1.37.3+k3s1   192.168.56.111   <none>        Alpine Linux v3.25   7.3.7-1-virt (amd64)   containerd://2.3.7-k3s1
```

### p2 - Partie 2 : K3s et trois applications simples

### p3 - Partie 3 : K3d et Argo CD

```
k3d cluster create --config confs/k3d-config.yaml
```

## Documentations
- [Our working notes](docs/)