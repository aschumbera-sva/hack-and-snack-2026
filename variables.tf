variable "environment" {
    description = "our workspace replacement for the Taskfile and HTTP Backend"
    type = string
}

variable "gitlab_base_url" {
    type = string
    description = "The Gitlab instance base URL, e.g., https://gitlab.com or https://mycompany.gitlab.com"
    default = "https://gitlab.com"
}

variable "gitlab_token" {
    type = string
    description = "The token to interact with Gitlab. Can we a Personal Access Token (PAT), Repository Access Token or  CI Job Token."
}

variable "gitlab_project_id" {
    type = number
    description = "ID of the gitlab project to create the runners for"
}

## runner variables

variable "runner_name" {
    type = string
}

variable "tags" {
    type = list(string)
    description = "Gitlab Runner Tags"
}