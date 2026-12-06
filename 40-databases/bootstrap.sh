#!/bin/bash

dnf install ansible -y
cd /home/ec2-user
git clone https://github.com/venkatvardhanjanapareddy/ansible-roboshop-v3.git
cd ansible-roboshop-v3
git pull
ansible-playbook -e component=mongodb main.yaml