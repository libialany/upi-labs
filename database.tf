# The DB subnet group is created from private subnets in two Availability
# Zones, which is required by RDS. The database itself is pinned to the same
# Availability Zone as the EC2 instance.
resource "aws_db_subnet_group" "this" {
  name        = "${var.project_name}-db"
  description = "Private subnets for the ${var.project_name} RDS instance"
  subnet_ids  = aws_subnet.private[*].id

  tags = {
    Name = "${var.project_name}-db"
  }
}

resource "aws_db_instance" "this" {
  identifier = "${var.project_name}-db"

  engine         = var.db_engine
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class
  port           = var.db_port

  allocated_storage = var.db_allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = var.db_name
  username = var.db_username

  # RDS stores and rotates the master password in Secrets Manager, so no
  # password is written to the Terraform configuration or state.
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.rds_ec2.id]
  availability_zone      = local.primary_az
  publicly_accessible    = false
  multi_az               = false

  backup_retention_period = 7
  copy_tags_to_snapshot   = true

  # Lab defaults. Set skip_final_snapshot = false and provide a
  # final_snapshot_identifier before using this in production.
  skip_final_snapshot = true
  deletion_protection = false

  tags = {
    Name = "${var.project_name}-db"
    Role = "database"
  }
}
