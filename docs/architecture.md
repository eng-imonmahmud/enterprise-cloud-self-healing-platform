# Architecture

The system utilizes an event-driven self-healing pattern.

```mermaid
flowchart TD
    A[EC2 Instance] -->|Emits Metrics| B(CloudWatch Metrics)
    B -->|CPU > 90%| C(CloudWatch Alarm)
    C -->|State Change: ALARM| D{EventBridge Rule}
    D -->|Invokes| E[AWS Lambda]
    E -->|Executes Reboot| A
    E -->|Writes Logs| F[CloudWatch Logs]
```

## Component Breakdown

1. **Amazon EC2 (Compute):** Hosts the workload. Managed securely via Systems Manager (SSM).
2. **Amazon CloudWatch (Observability):** Gathers telemetry (CPU Utilization). Alarms are configured to detect when utilization crosses critical thresholds.
3. **Amazon EventBridge (Event Bus):** Acts as the central nervous system, listening for state changes from CloudWatch and routing them to targets.
4. **AWS Lambda (Serverless Compute):** The incident response worker. It runs a Python script using the Boto3 SDK to identify the degraded instance and issue a reboot command.
5. **AWS IAM (Security):** Enforces least privilege. Ensures Lambda can only reboot instances and write logs, while EC2 can only communicate with SSM.
