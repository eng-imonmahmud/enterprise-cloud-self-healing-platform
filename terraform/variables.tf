variable "aws_region" {
  description = "AWS Region to deploy to"
  type        = string
  default     = "eu-central-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (Amazon Linux 2023). Leave empty to use latest data source."
  type        = string
  default     = ""
}

variable "cpu_alarm_threshold" {
  description = "CPU utilization threshold for the CloudWatch alarm"
  type        = number
  default     = 90
}
