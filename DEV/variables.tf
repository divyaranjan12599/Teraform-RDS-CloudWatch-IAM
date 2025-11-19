variable "aws_region" {
  type = string
  default = "ap-south-1"
}

variable "env" {
    type = string
    default = "dev"
}

variable "db_identifier" {
  type = string
  default = "goods-receipt-service-db"
}

variable "db_name" {
  type = string
  default = "goods-db"
}

variable "db_username" {
  description = "db username"
  type = string
  default = "root"
}

variable "db_password" {
  description = "db password"
  type = string
  default = "root"
}

variable "db_instance_class" {
  type = string
  default = "db-t3-medium"
}

variable "db_multi_az" {
  type = bool
  default = true
}

variable "db_engine_version" {
  type = string
  default = "postgres14"
}

variable "allocated_storage" {
  type = number
  default = 10
}

variable "backup_retention_days" {
  type = number
  default = 2
}

variable "allow_cidrs" {
  type = list(string)
  default = [ "10.0.1.0/24" ]
}

variable "monitoring_interval" {
  type = number
  default = 5
}

variable "connection_threshold" {
  type = number
  default = 2
}