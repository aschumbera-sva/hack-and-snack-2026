# my private project
data "gitlab_project" "hackandSnack_project" {
  id = var.gitlab_project_id
}

#create a gitlab runner token in our project for us to see
resource "gitlab_user_runner" "gitlab_runner" {

  runner_type = "project_type"
  project_id  = data.gitlab_project.hackandSnack_project.id
  locked      = true
  untagged    = false
  tag_list    = flatten(["hackandsnack", terraform.workspace, var.environment, var.tags])
  description = "Runner \"${var.runner_name}\" for environment \"${var.environment}\""

}
