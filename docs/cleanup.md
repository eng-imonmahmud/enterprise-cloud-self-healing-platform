# Cleanup Guide

To prevent unexpected charges on your AWS account, ensure all resources are destroyed when you are finished.

## Steps

1. **Navigate to the Terraform directory:**
   ```bash
   cd terraform
   ```

2. **Destroy Infrastructure:**
   Run the destroy command.
   ```bash
   terraform destroy
   ```
   *Type `yes` when prompted.*

3. **Verify:**
   Ensure the command completes successfully and reports that all resources have been destroyed.
