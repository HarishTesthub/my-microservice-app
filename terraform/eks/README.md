# EKS Terraform module

This directory contains Terraform configuration to create an Amazon EKS cluster and necessary networking resources for the `microservices-demo` application.

## Prerequisites

- AWS CLI configured with a profile that has permissions to create VPC, EKS, IAM, EC2, and related resources.
- Terraform installed locally.

## Files

- `providers.tf` - AWS provider configuration.
- `variables.tf` - Input variables for the EKS cluster and network.
- `main.tf` - EKS VPC, IAM, cluster, and node group resources.
- `outputs.tf` - Useful outputs from the created cluster.
- `terraform.tfvars` - Example variable values for the deployment.

## Deploy

1. Change into the EKS module directory:

    ```bash
    cd terraform/eks
    ```

2. Initialize Terraform:

    ```bash
    terraform init
    ```

3. Review the planned changes:

    ```bash
    terraform plan
    ```

4. Apply the configuration:

    ```bash
    terraform apply
    ```

    Type `yes` to confirm.

## Notes

- The module creates a dedicated VPC with one public subnet per availability zone and one private subnet per availability zone.
- Worker nodes are launched into the private subnets.
- The defaults are configured for a small development cluster; update values in `terraform.tfvars` before deploying to production.

## Cleanup

To destroy the created AWS resources:

```bash
cd terraform/eks
terraform destroy
```
