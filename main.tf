terraform {
  required_version = ">= 1.5.0"
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

resource "null_resource" "workflow_marker" {
  triggers = {
    project = var.project_name
    stage   = "infrastructure-description"
  }
}

variable "project_name" {
  type    = string
  default = "terraform-ansible-demo"
}

output "handoff_message" {
  value = "Terraform stage complete for ${null_resource.workflow_marker.triggers.project}. Run Ansible against your authorized target inventory."
}
