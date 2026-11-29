#!/bin/bash

component=$1
environment=$2
dnf install ansible -y
dnf install python3-pip -y
python3 -m pip install boto3 botocore
cd /home/ec2-user
git clone https://github.com/gowtham-roboshop/roboshop-ansible-v3.git
cd roboshop-ansible-v3
git pull # when you are running for 2nd time, if there is any change in repo we can pull the changes
ansible-playbook -e component=$component -e env=$environment main.yaml