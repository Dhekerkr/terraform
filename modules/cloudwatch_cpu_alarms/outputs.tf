output "cpu_high_alarm_name" {
  value = aws_cloudwatch_metric_alarm.cpu_high.alarm_name
}

output "cpu_low_alarm_name" {
  value = aws_cloudwatch_metric_alarm.cpu_low.alarm_name
}
