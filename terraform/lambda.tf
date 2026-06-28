data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../lambda/src"
  output_path = "${path.module}/../lambda/function.zip"
}

resource "aws_lambda_function" "incident_response_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "SelfHealingIncidentResponse"
  role             = aws_iam_role.lambda_execution_role.arn
  handler          = "index.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  timeout          = 30

  environment {
    variables = {
      TARGET_INSTANCE_ID = aws_instance.app_server.id
    }
  }
}

resource "aws_cloudwatch_log_group" "lambda_log_group" {
  name              = "/aws/lambda/${aws_lambda_function.incident_response_lambda.function_name}"
  retention_in_days = 7
}
