resource "aws_cloudwatch_event_rule" "cpu_alarm_rule" {
  name        = "IncidentResponseCPUAlarmRule"
  description = "Triggers when CloudWatch Alarm state changes to ALARM"

  event_pattern = jsonencode({
    source      = ["aws.cloudwatch"]
    detail-type = ["CloudWatch Alarm State Change"]
    detail = {
      state = {
        value = ["ALARM"]
      }
      alarmName = [aws_cloudwatch_metric_alarm.cpu_high.alarm_name]
    }
  })
}

resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.cpu_alarm_rule.name
  target_id = "InvokeLambda"
  arn       = aws_lambda_function.incident_response_lambda.arn
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.incident_response_lambda.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.cpu_alarm_rule.arn
}
