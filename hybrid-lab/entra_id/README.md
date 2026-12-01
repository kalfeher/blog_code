# Set up your CLI
## Install `azcli`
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