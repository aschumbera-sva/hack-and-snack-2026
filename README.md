# Hack & Snack 2026 - nicht jeder braucht S3 
## Terraform States in Gitlab clever managen

## Interact with Gitlab Instance

SSH documentation from Gitlab.com

- [Add SSH key to your account](https://docs.gitlab.com/user/ssh/#add-an-ssh-key-to-your-gitlab-account)
- [use SSH Key to interact with Gitlab](https://docs.gitlab.com/user/ssh/#configure-ssh-to-point-to-a-different-directory)

## requirements

- tofu or terraform
- taskfile (if you want to run it locally)
- access to Gitlab.com / your own gitlab instance

## Local Testing

### 1. install taskfile

MacOS:
`brew install go-task/tap/go-task`

Ubuntu 24: 
`apt install task`

Windows: Please use WSL2 or something similar.

### 2. fill in your .env file


0. create a token to be used in your project ([You need ATLEAST Maintainer access](https://docs.gitlab.com/user/infrastructure/iac/terraform_state/#initialize-an-opentofu-state-as-a-backend-by-using-gitlab-cicd))
1. create your .env file in one of the specified locations ([".env", "{{.ENV}}/.env.", "{{.HOME}}/.env"]) based on the provided sample
2. Put your token in there!


### 3. Run it! 

Syntax:
```

task 
# will output all available tasks

task tf:<taskname> WORKSPACE=<workspace>

# but WORKSPACE can go whereever
# for example

WORKSPACE=dev task tf:plan

```


## Pipeline


