#!/bin/bash
set -e

source source.me

ansible-galaxy collection install -f ../ansible-collection-epic
ansible-galaxy collection install -f ../ansible-collection-epic-infra

ansible-playbook -i inventory_acc --extra-var project_dir=$(pwd) einfachit.epic.decommission_container
ansible-playbook -i inventory_acc einfachit.epic.decommission_raspberries

ansible-playbook -i inventory_acc einfachit.epic.provision_raspberries
ansible-playbook -i inventory_acc einfachit.epic.configure_server
ansible-playbook -i inventory_acc --extra-var project_dir=$(pwd) einfachit.epic.provision_container
ansible-playbook -i inventory_acc --extra-var @users_acc.yml --extra-var project_dir=$(pwd) --extra-var @secrets_acc.yml einfachit.epic.configure_epicbackup
ansible-playbook -i inventory_acc einfachit.hpc.configure_server
