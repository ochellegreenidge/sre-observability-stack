# === Config ===
TF_DIR=terraform
ANSIBLE_DIR=ansible
KEY=~/.ssh/sre-takehome-key.pem
KEY_NAME=sre-takehome-key

# Automatically get your current IP
MYIP=$(shell curl -s ifconfig.me)/32

.PHONY: init apply destroy deploy inventory

init:
	cd $(TF_DIR) && terraform init

apply:
	cd $(TF_DIR) && terraform apply -var="my_ip=$(MYIP)" -var="key_name=$(KEY_NAME)"

destroy:
	cd $(TF_DIR) && terraform destroy -var="my_ip=$(MYIP)" -var="key_name=$(KEY_NAME)"

inventory:
	cd $(ANSIBLE_DIR) && ansible-inventory --graph

deploy:
	cd $(ANSIBLE_DIR) && ansible-playbook site.yml --private-key $(KEY)

rebuild: destroy apply deploy

