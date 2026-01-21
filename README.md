![img](doc/img/header-hack-snack-sva-2026.png)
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


### 0. install terraform or tofu

MacOS:

terraform: 
`brew tap hashicorp/tap`
`brew install hashicorp/tap/terraform`

opentofu:
`brew install opentofu`

Everyone else:

https://opentofu.org/docs/intro/install/ 
or
https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli


### 1. install taskfile

MacOS:
`brew install go-task/tap/go-task`

Ubuntu: 
`apt install task`

Windows: Please use WSL2 or something similar.

### 2. fill in your .env file


0. create a token to be used in your project ([You need ATLEAST Maintainer access](https://docs.gitlab.com/user/infrastructure/iac/terraform_state/#initialize-an-opentofu-state-as-a-backend-by-using-gitlab-cicd))

    Go to your project -> Settings -> Access Tokens
1. create your .env file in one of the specified locations ([".env", "{{.ENV}}/.env.", "{{.HOME}}/.env"]) based on the provided sample
2. Put your token in there!


### 3. Run it! 

Syntax:

```
task -l
# will output all available tasks
```

```
task tf:<taskname> WORKSPACE=<workspace>

# but WORKSPACE can go whereever
```
```
# for example

WORKSPACE=dev task tf:plan

```





## Pipeline with OpenTofu Gitlab Module

### Create a new Pipeline with the necessary parameters
![img](doc/img/cicd_new_pipeline.png)

### Check the plan job

as you can see, it is using our provided values for environment and using dev.tfvars

![img](doc/img/cicd_myenvironment_plan.png)

### This also creates the terraform state already

![img](doc/img/tf_state.png)

### also the environment 

![img](doc/img/myenvironment.png)

### after a successfull deploy , the ressource (our runner) is registered. 

![img](doc/img/runner_registered.png)

### our state is deployed and linked to the pipeline that deployed it last

![img](doc/img/tf_state_deployed.png)

### as is the environment

![img](doc/img/myenvironment_deployed.png)
