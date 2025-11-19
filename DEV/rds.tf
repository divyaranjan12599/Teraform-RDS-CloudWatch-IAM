resource "aws_db_instance" "postgres" {
  db_name                 = var.db_name
  identifier              = var.db_identifier
  engine                  = "postgres"
  engine_version          = var.db_engine_version
  instance_class          = var.db_instance_class
  allocated_storage       = var.allocated_storage
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.rds.name
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
  parameter_group_name    = aws_db_parameter_group.postgresql_params.name

  # Multi-AZ for high availability
  multi_az                = var.db_multi_az

  # Backups
  backup_retention_period = var.backup_retention_days
  backup_window           = "02:00-03:00"

  # Publish PostgreSQL logs to CloudWatch Logs (common export: "postgresql")
  enabled_cloudwatch_logs_exports = ["postgresql"]

  # Enhanced monitoring
  monitoring_interval     = var.monitoring_interval
  monitoring_role_arn     = aws_iam_role.rds_monitoring.arn

  # IAM DB auth
  iam_database_authentication_enabled = true

  # Deletion and final snapshot
  skip_final_snapshot     = false
  final_snapshot_identifier = "${var.db_identifier}-final-snapshot"

  # Tags
  tags = {
    Environment = var.env
    Project     = "goods-receipt-service"
  }
}