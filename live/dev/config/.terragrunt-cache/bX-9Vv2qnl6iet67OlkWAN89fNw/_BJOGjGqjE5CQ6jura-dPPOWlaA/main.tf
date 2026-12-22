resource "local_file" "config_file" {
  content  = "CONFIG_ID_${upper(var.env)}_999"
  filename = "${var.output_dir}/${var.env}-config.txt"
}