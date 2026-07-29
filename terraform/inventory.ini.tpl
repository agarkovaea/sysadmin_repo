[proxy]
devops-vm-1 ansible_host=${proxy_ip}

[backend]
%{ for index, ip in backend_ips ~}
devops-vm-${index + 2} ansible_host=${ip}
%{ endfor ~}

[all:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=/home/agarkovaea/.ssh/id_ed25519_devops
