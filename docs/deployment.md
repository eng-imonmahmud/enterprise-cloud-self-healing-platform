# Deployment Guide

This project is deployed completely via Terraform.

## Prerequisites
- Terraform >= 1.5.0
- AWS CLI installed and configured with credentials
- AWS Free Tier Account

## Steps

1. **Initialize Terraform:**
   Navigate to the `terraform/` directory and initialize the provider and modules.
   ```bash
   cd terraform
   terraform init
   ```

2. **Validate Configuration:**
   Ensure the syntax is correct.
   ```bash
   terraform validate
   ```

3. **Deploy Infrastructure:**
   Review the plan and apply the configuration.
   ```bash
   terraform apply
   ```
   *Type `yes` when prompted.*

4. **Review Outputs:**
   After a successful apply, Terraform will output key resource names, such as the `ec2_instance_id` and `lambda_function_name`. These will be used during the testing phase.
