resource "local_file" "app_file" {
  content  = "App running on [${var.env}] linked to [${var.config_id}]"
  filename = "${var.output_dir}/${var.env}-app.txt"
}
