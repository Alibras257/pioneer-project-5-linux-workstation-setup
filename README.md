# Pioneer DevOps - New Employee Workstation Setup

## Project Overview
This project simulates the onboarding of three new interns in a Linux environment. The goal is to build a secure multi-user workstation setup using Linux user accounts, groups, directory ownership, and file permissions. The project demonstrates foundational DevOps and Linux administration skills related to identity management and access control.

## Project Goals
- Create separate Linux user accounts for new interns
- Create group structures for shared and department-based access
- Build a secure directory hierarchy for projects
- Apply the principle of least privilege using Linux permissions
- Verify access controls through multi-user testing
- Document commands, setup decisions, and access results

## Repository Structure

```bash
pioneer-project-5-linux-workstation-setup/
├── diagrams/
│   └── permission-matrix.md
├── docs/
│   └── setup-guide.md
├── screenshots/
│   ├── user-group-verification.png
│   ├── directory-permissions.png
│   ├── intern1-access-test.png
│   ├── intern2-access-test.png
│   └── intern3-access-test.png
├── scripts/
│   └── workstation_setup.sh
├── .gitignore
└── README.md
Users Created
intern1
intern2
intern3
Groups Created
interns
engineering
design
marketing
User-to-Group Mapping
intern1 → interns, engineering
intern2 → interns, design
intern3 → interns, marketing
Directory Structure
The following directory hierarchy was created:

bash
/workstation/
├── shared_projects/
└── departments/
    ├── engineering/
    ├── design/
    └── marketing/
Access Model
All interns can access /workstation/shared_projects
Only members of the correct department group can access their department folder
Unauthorized users are denied access to other departments
Permissions Summary
shared directory group: interns
engineering directory group: engineering
design directory group: design
marketing directory group: marketing
Permissions used:

bash
770
This means:

owner: full access
group: full access
others: no access
Verification Performed
Access was tested by switching into each intern account and checking:

access to shared directory
access to assigned department directory
denial of access to unauthorized department directories
Documentation
docs/setup-guide.md contains step-by-step commands and explanations
diagrams/permission-matrix.md contains the access matrix and permission mapping
screenshots/ contains terminal evidence of setup and verification
Security Notes
no passwords were stored in the repository
least privilege was applied using ownership and permissions
access was granted only through required group membership
Author
Ibraheem Aloyinlapa
