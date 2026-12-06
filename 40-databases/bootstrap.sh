#!/bin/bash

component=$1
environment=$2

dnf install ansible -y
cd /home/ec2-user
git clone https://github.com/venkatvardhanjanapareddy/ansible-roboshop-v3.git
cd ansible-roboshop-v3
git pull # if ansible is running 2nd time it pulls the new code if there is a change/new code
ansible-playbook -e component=$component -e env=$environment main.yaml