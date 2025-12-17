terraform {
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "~> 18.6.0"
    }

  }
}

provider "gitlab" {
  token = var.gitlab_token
  base_url = "https://${var.gitlab_base_url}"
}