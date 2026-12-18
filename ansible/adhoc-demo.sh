#!/usr/bin/env bash
# Ad-hoc команди Ansible (практичне завдання 7)
# Запуск на lab-control:  bash ~/ansible/adhoc-demo.sh
set -euo pipefail
cd "$(dirname "$0")"

echo "=== 1. ping усіх керованих хостів ==="
ansible web -m ansible.builtin.ping

echo
echo "=== 2. command/shell: hostname + uptime ==="
ansible web -m ansible.builtin.shell -a 'hostname; uptime'

echo
echo "=== 3. apt: встановити пакет htop (--become) ==="
ansible web -m ansible.builtin.apt -a 'name=htop state=present' --become

echo
echo "=== 4. copy: створити файл на всіх хостах (--become) ==="
ansible web -m ansible.builtin.copy \
  -a 'content="Created by Ansible ad-hoc command\n" dest=/opt/adhoc-ansible.txt mode=0644' --become

echo
echo "=== 5. command: прочитати створений файл ==="
ansible web -m ansible.builtin.command -a 'cat /opt/adhoc-ansible.txt'

echo
echo "=== 6. setup: факти про хости (фільтр) ==="
ansible web -m ansible.builtin.setup -a 'filter=ansible_hostname'

echo
echo "=== 7. command: docker ps на web-хостах ==="
ansible web -m ansible.builtin.command -a 'docker ps'

echo
echo "=== 8. user: створити користувача student (--become) ==="
ansible web -m ansible.builtin.user -a 'name=student shell=/bin/bash state=present' --become
