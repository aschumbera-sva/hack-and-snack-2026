# resource "local_file" "simple_file" {
#     filename = "${var.environment}.txt"
#     content = "This is the ${var.environment} file!\n ${var.content}\n Terraform workspace will always be default: ${terraform.workspace}" 
# }


# resource "local_file" "complex_file" {
#     filename = "${var.environment}_complex.txt"
#     content = <<EOT
# This is the ${var.environment} complex file!
# ${var.content}
# Terraform workspace will always be default: ${terraform.workspace}
# EOT
# }   

