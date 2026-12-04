# Incus

Install and start incus:

```
sudo dnf install -y incus
sudo usermod -aG incus-admin $USER
newgrp incus-admin
sudo systemctl enable --now incus
incus admin init --minimal
```
Launch fedora vm:

```
incus launch images:fedora/45/cloud sandbox --vm \
  -c cloud-init.user-data="$(
    VM_PASSWD_HASH="$(openssl passwd -6 'password')" \
    VM_SSH_PUB="$(cat ~/.ssh/id_rsa.pub)" \
    VM_SSH_PRIV_INDENTED="$(sed 's/^/      /' ~/.ssh/id_rsa)" \
    envsubst '${VM_PASSWD_HASH} ${VM_SSH_PUB} ${VM_SSH_PRIV_INDENTED}' < user-data.template.yaml
  )"
```

## Troubleshotting

Fix network issues in a fedora host:

```
sudo firewall-cmd --zone=trusted --change-interface=incusbr0 --permanent && \
sudo firewall-cmd --reload

# if docker is installed
(sudo iptables -C DOCKER-USER -i incusbr0 -j ACCEPT 2>/dev/null || sudo iptables -I DOCKER-USER -i incusbr0 -j ACCEPT 2>/dev/null || true) && \
(sudo iptables -C DOCKER-USER -o incusbr0 -j ACCEPT 2>/dev/null || sudo iptables -I DOCKER-USER -o incusbr0 -j ACCEPT 2>/dev/null || true)

# restart running instances
incus restart --all
```
