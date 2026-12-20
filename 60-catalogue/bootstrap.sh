#! /bin/bash

component=$1
environment=$2
app_version=$3


dnf install ansible -y
cd /home/ec2-user
git clone https://github.com/venkatvardhanjanapareddy/ansible-roboshop-v3.git
cd /ansible-roboshop-v3
git pull
ansible-playbook -e component=$component -e environemnt=$environment app_version=$app_version main.yaml 