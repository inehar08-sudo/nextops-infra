# nextops-infra

Terraform configuration for provisioning the NextOps Azure infrastructure in
development, QA, and production.

## Repository layout

```text
environments/
  dev/
  qa/
  prod/
modules/
  azurerm_rg/
  azurerm_vnet/
  azurerm_snet/
  azurerm_linux_vm/
```

Each environment root composes the resource group, virtual network, subnet,
and Linux VM modules. The module dependencies ensure those resources are
created in order.

## Before running Terraform

For the environment you want to deploy:

1. Update `terraform.tfvars` with a strong VM admin password and your public
   IP address in `ssh_source_address_prefix` using CIDR notation (for example,
   `your.ip.address/32`). The current `203.0.113.10/32` value is a reserved
   documentation address and is only a placeholder.
2. In `provider.tf`, replace the backend resource group and storage account
   placeholders with the names of an existing Azure Storage backend. The
   `tfstate` container must also exist before initialization. Each environment
   uses a distinct state key.
3. Authenticate to Azure using your organization's approved method and select
   the intended subscription.

Environment `terraform.tfvars` files are ignored by Git because they may
contain secrets. Keep real credentials out of source control.

## Initialize, validate, and deploy

Run these commands from the environment directory (for example,
`environments/qa`):

```sh
terraform init
terraform validate
terraform plan
terraform apply
```

Repeat from `environments/dev` or `environments/prod` for those environments.
Review the plan before applying. The environment samples currently use
`Standard_B1s`; review VM sizing and network ranges against workload and
organization requirements before deploying.
