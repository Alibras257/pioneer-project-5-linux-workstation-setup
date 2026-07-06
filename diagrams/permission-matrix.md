# Permission Matrix and Directory Map

## Directory Structure

```bash
/workstation/
├── shared_projects/
└── departments/
    ├── engineering/
    ├── design/
    └── marketing/
Group Ownership
/workstation/shared_projects → group: interns
/workstation/departments/engineering → group: engineering
/workstation/departments/design → group: design
/workstation/departments/marketing → group: marketing
Permissions Applied
All project directories were assigned permission mode:

bash
770
This means:

owner: read, write, execute
group: read, write, execute
others: no access
User-to-Group Matrix
User    interns engineering design  marketing
intern1 Yes Yes No  No
intern2 Yes No  Yes No
intern3 Yes No  No  Yes
Access Matrix
User    shared_projects engineering design  marketing
intern1 Allowed Allowed Denied  Denied
intern2 Allowed Denied  Allowed Denied
intern3 Allowed Denied  Denied  Allowed
Least Privilege Model
The setup follows the principle of least privilege:

all interns can access shared resources
interns can access only their assigned department directory
access to unrelated department directories is blocked
Summary
This permission model supports collaboration in the shared workspace while protecting department-specific directories from unauthorized access.
