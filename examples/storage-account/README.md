# Azure Storage Account (isolated Terraform lab)

Example creates a private, HTTPS-only Standard LRS storage account in an **existing** resource group. It does not create a public endpoint or grant roles.

## Prerequisites
- Terraform and Azure CLI installed, `az login` completed with the correct subscription selected.
- Existing resource group and sufficient Azure permissions.
- Globally unique storage account name. Storage accounts may incur charges if applied.

## Review without provisioning
```bash
cd examples/storage-account
terraform fmt -check
terraform init -backend=false
terraform validate
terraform plan -var='resource_group_name=YOUR_RG' -var='storage_account_name=youruniquelabname123'
```

`terraform plan` needs Azure credentials and access to the existing resource group. Run `terraform apply` manually only after reviewing cost and configuration. With public network access disabled, data-plane access requires appropriate private connectivity. No deployment automation is configured for this example.
