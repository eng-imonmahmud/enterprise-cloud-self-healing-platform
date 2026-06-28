# Testing Guide

This guide walks through triggering the self-healing incident response mechanism.

## 1. Connect to the EC2 Instance
Since the instance has no SSH ports open, use AWS Systems Manager (SSM) Session Manager.

```bash
aws ssm start-session --target <EC2_INSTANCE_ID>
```

## 2. Trigger a CPU Spike
Once inside the instance, run the stress test script to artificially spike the CPU to 100%.

```bash
sudo su
bash /var/tmp/stress_test.sh # Or curl it from the repo
```
*(Alternatively, you can install stress-ng and run it directly: `stress-ng --cpu 4 --timeout 300s`)*

## 3. Observe the Response Workflow
- **CloudWatch Metrics:** Within 1-2 minutes, you will see CPU Utilization hit 100%.
- **CloudWatch Alarm:** The alarm will transition from `OK` to `ALARM`.
- **EventBridge:** The state change will trigger the event rule.
- **AWS Lambda:** The function executes. You can view the output in CloudWatch Logs (`/aws/lambda/SelfHealingIncidentResponse`).
- **EC2 Recovery:** The instance will be rebooted, terminating the stress test and bringing CPU utilization back to baseline. The alarm will transition back to `OK`.
