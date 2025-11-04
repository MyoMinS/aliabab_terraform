
# Quick usage
# 1. copy terraform.tfvars.example -> terraform.tfvars and set values
# 2. terraform init
# 3. terraform plan
# 4. terraform apply

# Tips
# - Use a backend (remote state like OSS or Terraform Cloud) for team environments.
# - Keep images and instance types as variables so you can add new ecs_instances entries later.
# - When adding many instances with different specs, add entries to variable "ecs_instances" map in tfvars.

# Example ecs_instances entry (repeat / add as many keys as you want):
# ecs_instances = {
# web-01 = {
# instance_type = "ecs.c6.large"
# image_id = "ubuntu_20_04_x64_20G_disk"
# internet_max_bandwidth_out = 5
# }
# }

# End of project
