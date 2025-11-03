# infra — Azure Hosted Citrix (scaffold)

This folder contains a minimal scaffold to build a custom Citrix-ready image with Packer and deploy infrastructure with Terraform.

Goals
- Prefer Terraform for IaC. Use Packer to bake a Windows image (Citrix base image). Use Ansible for post-provision configuration where helpful.

Quick workflow
1. Authenticate to Azure (Azure CLI): `az login` and set the right subscription.
2. Build an Azure managed image with Packer (it requires Azure service principal env vars). The packer build will create a managed image in the specified resource group.
3. Run `terraform init` and `terraform apply` in `infra/terraform` passing the managed image id (output from packer/az) into the `image_id` variable.

Notes and safety
- This is a scaffold. Do NOT commit secrets. All credentials (Azure service principal, VM admin password) must be passed via environment variables or secret storage.
- Real Citrix installation requires vendor media and licensing; this scaffold does not include proprietary installers. Use `ansible/playbook.yml` to run the vendor installers from a secure artifact store.

Files
- `packer/citrix-image.pkr.hcl` — Packer HCL template to build an Azure managed image.
- `infra/terraform/*` — Terraform provider and simple resources (resource group, vnet, subnet, Windows VM using `image_id`).
- `ansible/playbook.yml` — Example Ansible play to run post-provision steps on Windows VMs.
