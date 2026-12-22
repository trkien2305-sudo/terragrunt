include "root" {
    path = find_in_parent_folders("root.hcl")
}
locals {
    env_vars = read_terragrunt_config(find_in_parent_folders("env.hcl"))
}
terraform {
    source = "../../../modules/app"
}
dependency "config" {
    config_path = "../config"
    
    mock_outputs = {
        config_id = "MOCK_CONFIG_ID"
    }
    mock_outputs_allowed_terraform_commands = ["validate","plan"]
}
inputs = {
    env        = local.env_vars.locals.env
    output_dir = "${get_parent_terragrunt_dir()}/../output"
    config_id  = dependency.config.outputs.config_id
}