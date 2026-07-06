# Linux Workstation Setup Guide

## Overview
This document explains the steps used to create a secure Linux onboarding environment for three interns. The setup includes user creation, group administration, directory organization, permission assignment, and access verification.

## Step 1: Create Groups
The following groups were created:

```bash
sudo groupadd interns
sudo groupadd engineering
sudo groupadd design
sudo groupadd marketing
Purpose
interns provides shared access to common project resources
department groups restrict access to department-specific directories
Step 2: Create User Accounts
Three Linux users were created:

bash
sudo useradd -m -s /bin/bash intern1
sudo useradd -m -s /bin/bash intern2
sudo useradd -m -s /bin/bash intern3
Explanation
-m creates a home directory
-s /bin/bash sets Bash as the login shell
Step 3: Assign Users to Groups
Users were added to both the shared interns group and one department-specific group.

bash
sudo usermod -aG interns,engineering intern1
sudo usermod -aG interns,design intern2
sudo usermod -aG interns,marketing intern3
Verification
User group membership was verified using:

bash
id intern1
id intern2
id intern3
Step 4: Create Directory Hierarchy
The project directories were created using:

bash
sudo mkdir -p /workstation/shared_projects
sudo mkdir -p /workstation/departments/engineering
sudo mkdir -p /workstation/departments/design
sudo mkdir -p /workstation/departments/marketing
Resulting structure
bash
/workstation/
├── shared_projects/
└── departments/
    ├── engineering/
    ├── design/
    └── marketing/
Step 5: Set Ownership
Ownership was configured so that each folder belongs to the correct access group.

bash
sudo chown root:interns /workstation/shared_projects
sudo chown root:engineering /workstation/departments/engineering
sudo chown root:design /workstation/departments/design
sudo chown root:marketing /workstation/departments/marketing
Step 6: Apply Permissions
Permissions were set using:

bash
sudo chmod 770 /workstation/shared_projects
sudo chmod 770 /workstation/departments/engineering
sudo chmod 770 /workstation/departments/design
sudo chmod 770 /workstation/departments/marketing
Meaning of 770
owner: read, write, execute
group: read, write, execute
others: no permissions
This implements least privilege by preventing unauthorized access.

Step 7: Verify Ownership and Permissions
Permissions were checked with:

bash
ls -ld /workstation/shared_projects
ls -ld /workstation/departments/engineering
ls -ld /workstation/departments/design
ls -ld /workstation/departments/marketing
Step 8: Verify Access Control
Access was tested by switching to each user account.

intern1 test
bash
su - intern1
cd /workstation/shared_projects
cd /workstation/departments/engineering
cd /workstation/departments/design
exit
Expected result:

shared_projects: allowed
engineering: allowed
design: denied
intern2 test
bash
su - intern2
cd /workstation/shared_projects
cd /workstation/departments/design
cd /workstation/departments/marketing
exit
Expected result:

shared_projects: allowed
design: allowed
marketing: denied
intern3 test
bash
su - intern3
cd /workstation/shared_projects
cd /workstation/departments/marketing
cd /workstation/departments/engineering
exit
Expected result:

shared_projects: allowed
marketing: allowed
engineering: denied
Technical Decisions
Why groups were used
Groups provide a scalable way to manage permissions for multiple users without assigning permissions individually to each account.

Why 770 was used
Permission 770 ensures only the owner and group members can access the directory. All other users are denied.

Why root was kept as owner
Keeping root as the directory owner preserves administrative control while allowing group-based collaboration.

Conclusion
The Linux workstation environment was successfully configured for three interns using secure user management, group-based access control, and least-privilege permissions.
