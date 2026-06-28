output "ec2_instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.app_server.id
}

output "ec2_public_ip" {
  description = "The public IP of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "lambda_function_name" {
  description = "The name of the Lambda function"
  value       = aws_lambda_function.incident_response_lambda.function_name
}

output "cloudwatch_alarm_name" {
  description = "The name of the CloudWatch Alarm"
  value       = aws_cloudwatch_metric_alarm.cpu_high.alarm_name
}

output "eventbridge_rule_name" {
  description = "The name of the EventBridge Rule"
  value       = aws_cloudwatch_event_rule.cpu_alarm_rule.name
}
