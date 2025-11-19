resource "aws_db_parameter_group" "postgresql_params" {
  name        = "${var.db_identifier}-pg-params"
  family      = "postgres14"
  description = "Custom parameter group to enable DB logging to be exported"

  parameter {
    name  = "log_min_messages"
    value = "warning"
  }

  parameter {
    name  = "log_min_error_statement"
    value = "error"
  }
}