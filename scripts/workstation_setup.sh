#!/bin/bash

sudo groupadd interns
sudo groupadd engineering
sudo groupadd design
sudo groupadd marketing

sudo useradd -m -s /bin/bash intern1
sudo useradd -m -s /bin/bash intern2
sudo useradd -m -s /bin/bash intern3

sudo usermod -aG interns,engineering intern1
sudo usermod -aG interns,design intern2
sudo usermod -aG interns,marketing intern3

sudo mkdir -p /workstation/shared_projects
sudo mkdir -p /workstation/departments/engineering
sudo mkdir -p /workstation/departments/design
sudo mkdir -p /workstation/departments/marketing

sudo chown root:interns /workstation/shared_projects
sudo chown root:engineering /workstation/departments/engineering
sudo chown root:design /workstation/departments/design
sudo chown root:marketing /workstation/departments/marketing

sudo chmod 770 /workstation/shared_projects
sudo chmod 770 /workstation/departments/engineering
sudo chmod 770 /workstation/departments/design
sudo chmod 770 /workstation/departments/marketing

echo "Workstation setup completed."
