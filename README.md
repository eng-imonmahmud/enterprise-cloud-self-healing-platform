# Automated Cloud Observability & Self-Healing Incident Response System

[![Terraform](https://img.shields.io/badge/Terraform-1.5%2B-623CE4.svg?style=for-the-badge&logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Free_Tier-232F3E.svg?style=for-the-badge&logo=amazon-aws)](https://aws.amazon.com/)
[![Python](https://img.shields.io/badge/Python-3.12-3776AB.svg?style=for-the-badge&logo=python)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](#license)

## 📌 Professional Overview
This project demonstrates a fully automated, event-driven, self-healing cloud infrastructure entirely within AWS. Designed with enterprise-grade cloud engineering principles, the system continuously monitors an EC2 workload for anomalies. Upon detecting critical CPU exhaustion, it autonomously triggers an event-driven remediation workflow to recover the instance—requiring zero human intervention.

This robust incident response architecture leverages Infrastructure as Code (IaC) for reproducible deployments, strict Least Privilege IAM roles for security, and Serverless computing for cost-efficient operations.

---

## 🚦 Project Status
- ✅ **Infrastructure Successfully Provisioned**
- ✅ **End-to-End Validation Passed**
- ✅ **Self-Healing Workflow Verified**
- ✅ **Repository Security Audit Passed**
- ✅ **Recruiter Portfolio Ready**

---

## 🌟 Key Features
- **Infrastructure as Code (IaC):** 100% of resources provisioned seamlessly via Terraform.
- **Event-Driven Resilience:** CloudWatch metrics seamlessly invoke EventBridge rules.
- **Automated Remediation:** AWS Lambda executes Python (Boto3) scripts to autonomously recover degraded instances.
- **Strict Security Posture:** Follows IAM Least Privilege principles. Instances are isolated with no open inbound ports; all access is securely routed via Systems Manager (SSM).
- **Cost-Optimized Architecture:** Architected to run entirely within the AWS Free Tier bounds without sacrificing reliability.

---

## 🛠 AWS Services & Technology Stack

| Category | Technology / Service | Description |
| :--- | :--- | :--- |
| **IaC** | **Terraform** | Automates the end-to-end provisioning of AWS resources. |
| **Compute** | **Amazon EC2** | Hosts the application workload (Amazon Linux 2023). |
| **Serverless** | **AWS Lambda** | Executes incident response automation (Python 3.12). |
| **Observability** | **Amazon CloudWatch** | Monitors CPU metrics and handles centralized logging. |
| **Routing** | **Amazon EventBridge** | Decouples alerts and triggers the Lambda function. |
| **Security** | **AWS IAM** | Granular, role-based access control policies. |
| **Management** | **AWS Systems Manager** | Secure, agent-based interaction without SSH exposure. |

---

## 🏗 Architecture Overview

The system utilizes an event-driven self-healing pattern.

```mermaid
flowchart TD
    A[EC2 Instance\nWorkload] -->|Emits Metrics| B(CloudWatch Metrics)
    B -->|CPU > 90%| C(CloudWatch Alarm)
    C -->|State Change:\nALARM| D{EventBridge Rule}
    D -->|Invokes| E[AWS Lambda\nPython/Boto3]
    E -->|Executes Reboot| A
    E -->|Writes Logs| F[CloudWatch Logs]
```

### Event Flow & Workflows
1. **Monitoring Workflow:** EC2 natively streams metric telemetry to CloudWatch.
2. **Validation Workflow:** A stress-test script (`stress-ng`) is securely injected via Systems Manager (SSM) to artificially spike CPU usage.
3. **Self-Healing Workflow:** CloudWatch triggers an Alarm -> EventBridge catches the state transition -> Lambda dynamically retrieves the impacted instance and issues an EC2 Reboot command.

---

## 📁 Repository Structure

```text
.
├── screenshots/          # Evidence of deployment and validation
├── architecture/         # Architecture diagrams and flows
├── docs/                 # Operational guides
├── lambda/
│   └── src/
│       └── index.py      # Boto3 auto-remediation logic
├── scripts/
│   └── stress_test.sh    # Validation script for CPU exhaustion
├── terraform/            # IaC Modules
│   ├── cloudwatch.tf     # Observability and Alarms
│   ├── ec2.tf            # Compute and Security Groups
│   ├── eventbridge.tf    # Event routing rules
│   ├── iam.tf            # Roles, Policies, and Attachments
│   ├── lambda.tf         # Serverless function configuration
│   ├── main.tf           # Data sources (VPC, Subnets, AMI)
│   ├── outputs.tf        # Critical resource IDs
│   ├── providers.tf      # AWS Provider configuration
│   └── variables.tf      # Extensible parameters
└── README.md             # Project documentation
```

### Terraform Module Overview
The Terraform configuration is modularized to mimic enterprise patterns, promoting readability and separation of concerns. Data blocks are utilized to dynamically fetch default VPC configurations, avoiding hardcoded network values.

---

## 🔒 Security Considerations & IAM Least Privilege Summary
- **No Hardcoded Secrets:** Zero AWS credentials or sensitive configurations exist in the repository. A rigorous `.gitignore` prohibits `tfstate` leaks.
- **Compute Security:** EC2 instance has an empty Ingress Security Group. There is no SSH access.
- **SSM Role:** EC2 assumes the `AmazonSSMManagedInstanceCore` policy solely for secure remote management.
- **Lambda Role:** Bound strictly to `ec2:RebootInstances` and `ec2:DescribeInstances` alongside CloudWatch logging permissions (`logs:CreateLogStream`, `logs:PutLogEvents`).

---

## 🚀 Deployment & Testing Procedure

### 1. Deployment Workflow
```bash
cd terraform
terraform init
terraform validate
terraform apply -auto-approve
```

### 2. Testing Procedure (Validating Self-Healing)
Using AWS CLI to securely execute the stress test via Systems Manager:
```bash
aws ssm send-command \
  --instance-ids "<YOUR_INSTANCE_ID>" \
  --document-name "AWS-RunShellScript" \
  --parameters '{"commands":["stress-ng --cpu 4 --timeout 300s --metrics-brief"]}' \
  --region eu-central-1
```

### 3. Validation Results
- The CPU gracefully spikes above 90%.
- The CloudWatch Alarm transitions to `ALARM`.
- EventBridge triggers Lambda instantly.
- Lambda reboots the instance, bringing metrics back to healthy (`OK`) parameters.

---

## 📸 Screenshot Gallery

### Infrastructure
![EC2 Instance](screenshots/EC2Instancesi-0a0458ac9dcd82403.png)

### Observability & Monitoring
![CloudWatch Overview](screenshots/CloudWatch%20overview.png)
![EC2 Monitoring Tab](screenshots/Instance%20summary%20for%20i-0a0458ac9dcd82403%20%28SelfHealingAppServer%29%20Monitoring%20Tab.png)

### CloudWatch Alarms
![CloudWatch Alarm Details](screenshots/CloudWatchAlarmsAppServer-High-CPU-Utilization.png)
![CloudWatch Alarm History](screenshots/CloudWatchAlarmsAppServer-High-CPU-Utilizationalerm%20history.png)

### EventBridge Event Routing
![EventBridge Rules List](screenshots/Amazon%20EventBridge%20Rules.png)
![Auto Scaling Managed Rule](screenshots/Amazon%20EventBridge%20Rules%20AutoScalingManagedRule.png)
![Custom Incident Response Rule](screenshots/Amazon%20EventBridge%20Rules%20IncidentResponseCPUAlarmRule.png)

### Serverless Automation (Lambda)
![Lambda Function Overview](screenshots/LambdaFunctionsSelfHealingIncidentResponse.png)
![Lambda Code Snapshot](screenshots/Lamda%20Code.png)
![Lambda Monitoring](screenshots/LambdaFunctionsSelfHealingIncidentResponsemonitortab.png)
![Lambda Execution Logs](screenshots/CloudWatch%20Log%20management%20awslambdaSelfHealingIncidentResponse.png)

### IAM & Security
![IAM Roles Overview](screenshots/IAMRoles.png)

---

## 🔮 Project Highlights & Future Enhancements
- **Highlights:** Achieved full IaC deployment coupled with reactive, agentless security controls resulting in a highly resilient architecture.
- **Future Enhancements:**
  - Introduce Amazon SNS to alert administrators via Email/SMS when auto-remediation triggers.
  - Implement Auto Scaling Groups (ASG) to completely terminate and replace instances instead of rebooting.
  - Migrate Terraform state to a remote S3 backend with DynamoDB state locking.

## 🧠 Lessons Learned
- **Event-Driven Paradigms:** Decoupling monitoring (CloudWatch) from compute execution (Lambda) using EventBridge significantly reduces system coupling and increases reliability.
- **SSM Superiority:** Leveraging Systems Manager eliminated the risks associated with Bastion Hosts, exposed SSH keys, and public IP requirements.

## 🧹 Cleanup Process
Automated cleanup ensures no lingering costs.
```bash
cd terraform
terraform destroy -auto-approve
```

---

## 📜 License
Distributed under the MIT License.

## 👨‍💻 Author

**Imon Mahmud**  
*IT SPECIALIST | CLOUD INFRASTRUCTURE & AI AUTOMATION ENGINEER*

---
<div align="center">
  <sub>Built with ❤️ by a passionate Cloud Engineer.</sub>
</div>
