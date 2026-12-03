# 03 — Terraform and Ansible workflow

This example demonstrates a clean separation of responsibilities:
- Terraform describes infrastructure.
- Terraform outputs provide connection details.
- Ansible configures a host after infrastructure exists.

The included Terraform creates a local-only `null_resource` example to demonstrate a handoff without provisioning billable cloud resources. The Ansible playbook is a generic post-provisioning configuration example.

## Run
1. Install Terraform and Ansible.
2. Run `terraform init` and `terraform validate`.
3. Run `terraform plan` and inspect the output.
4. Review `configure.yml`; supply your own inventory and host access.
5. Run Ansible only against systems you are authorized to manage.

This is a workflow demonstration, not a production deployment.
