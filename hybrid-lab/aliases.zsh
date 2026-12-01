# Aliases for the hybrid-lab project


# Terraform aliases
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfr='terraform plan -refresh-only' # do not use 'terraform refresh' any more
alias tfaa='terraform apply -auto-approve'
alias tfaar='terraform apply -auto-approve --refresh-only'
alias tfd='terraform destroy'
alias tfv='terraform validate'
alias tfm='terraform fmt -recursive'