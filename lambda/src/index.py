import os
import boto3
import logging
import json

# Configure logging
logger = logging.getLogger()
logger.setLevel(logging.INFO)

# Initialize AWS clients
ec2_client = boto3.client('ec2')

def lambda_handler(event, context):
    """
    Lambda function to automatically reboot an EC2 instance 
    when a CloudWatch CPU Utilization alarm triggers.
    """
    logger.info("Received event from EventBridge:")
    logger.info(json.dumps(event))
    
    # Retrieve target instance ID from environment variables
    target_instance_id = os.environ.get('TARGET_INSTANCE_ID')
    
    if not target_instance_id:
        logger.error("TARGET_INSTANCE_ID environment variable is missing.")
        return {
            'statusCode': 500,
            'body': json.dumps('Configuration error: TARGET_INSTANCE_ID is missing.')
        }

    try:
        # Check instance state before rebooting
        response = ec2_client.describe_instances(InstanceIds=[target_instance_id])
        instance_state = response['Reservations'][0]['Instances'][0]['State']['Name']
        
        logger.info(f"Target Instance {target_instance_id} current state is: {instance_state}")
        
        if instance_state != 'running':
            logger.warning(f"Instance {target_instance_id} is not running. Current state: {instance_state}. Skipping reboot.")
            return {
                'statusCode': 400,
                'body': json.dumps(f"Instance is not in a running state to be rebooted. State: {instance_state}")
            }
            
        # Perform the reboot
        logger.info(f"Initiating reboot for instance: {target_instance_id} to recover from CPU spike...")
        ec2_client.reboot_instances(InstanceIds=[target_instance_id])
        logger.info(f"Successfully sent reboot command to instance: {target_instance_id}")
        
        return {
            'statusCode': 200,
            'body': json.dumps(f"Successfully triggered reboot for instance {target_instance_id}")
        }
        
    except Exception as e:
        logger.error(f"Failed to reboot instance {target_instance_id}: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps(f"Failed to reboot instance: {str(e)}")
        }
