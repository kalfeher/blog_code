# 1. Set Up Your CLI
## Install `azure-cli`
For OS specific Azure CLI install instructions [read here](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli?view=azure-cli-latest).

```zsh
# Install via homebrew on MacOS
brew update && brew install azure-cli
```

## Configure Defaults
Set your default Azure subscription:

```bash
az account set --subscription 'your-subscription-id-or-name'
```

You can also edit the file directly, but this isn't recommended.

```ini
# ~/.azure/clouds.config
[AzureCloud]
subscription = 11111111-2222-2222-2222-33333333
```

You can also export the subscription as an environment variable.

```bash
export ARM_SUBSCRIPTION_ID="11111111-2222-2222-2222-33333333"
```
## Set Up Aliases
If you haven't followed previous lab set up posts, you may wish to copy [aliases.zsh](https://github.com/kalfeher/blog_code/blob/main/hybrid-lab/aliases.zsh) into `~/.zsh/aliases.zsh` on your PC. Then call the aliases file from within `~/.zshrc`:

```bash
...
[[ -f ~/.zsh/aliases.zsh ]] && source ~/.zsh/aliases.zsh
...
```
Now you can use:

`tfp`

instead of:

`terraform plan`

# 2. Create A Private Key
You'll need a private key to create the authentication certificate generated in `lab-foundations`. Do not save the private key in your repository or a location accessible by others.
```bash
CERT_SERVICE_PRINCIPLE_NAME="lab-foundation-sp"
openssl genrsa -out ~/.azure/certs/${CERT_SERVICE_PRINCIPLE_NAME}-priv.pem 4096
```
# 3. Create The Authentication Certificate
With the prerequisites out of the way you can create the foundations of your Entra lab.
```bash
cd lab-foundations
az login # we need to login interactively to create our cert
tfi # initialise terraform
tfp # generate a plan and review it
tfa # apply changes. You'll be prompted to confirm those changes at runtime.
```