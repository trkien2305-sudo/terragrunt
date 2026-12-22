include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env_vars = read_terragrunt_config(find_in_parent_folders("env.hcl"))
}

terraform {
  source = "../../../modules/config"
}

inputs = {
  env        = local.env_vars.locals.env
  output_dir = "${get_parent_terragrunt_dir()}/../output"
}