# CPU Utilization > 60%
resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "${var.db_identifier}-cpu-high"
  alarm_description   = "Alarm when CPU > 60%"
  namespace           = "AWS/RDS"
  metric_name         = "CPUUtilization"
  dimensions = {
    DBInstanceIdentifier = aws_db_instance.postgres.id
  }
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 3
  threshold           = 60
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "ignore"
}

# FreeableMemory < 300MB
resource "aws_cloudwatch_metric_alarm" "low_freeable_memory" {
  alarm_name          = "${var.db_identifier}-low-freeable-memory"
  alarm_description   = "FreeableMemory below 300 MB"
  namespace           = "AWS/RDS"
  metric_name         = "FreeableMemory"
  dimensions = {
    DBInstanceIdentifier = aws_db_instance.postgres.id
  }
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 3
  threshold           = 314572800  # 300 * 1024 * 1024 bytes
  comparison_operator = "LessThanThreshold"
  treat_missing_data  = "ignore"
}

# DatabaseConnections > threshold (set via variable)
resource "aws_cloudwatch_metric_alarm" "db_connections_high" {
  alarm_name          = "${var.db_identifier}-db-connections-high"
  alarm_description   = "DatabaseConnections above configured threshold"
  namespace           = "AWS/RDS"
  metric_name         = "DatabaseConnections"
  dimensions = {
    DBInstanceIdentifier = aws_db_instance.postgres.id
  }
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 3
  threshold           = var.connection_threshold
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "ignore"
}