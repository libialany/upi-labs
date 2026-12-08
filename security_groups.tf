# Workload-specific security group pair:
#   ec2-rds-x -> attached to the EC2 instance, egress only to rds-ec2-x
#   rds-ec2-x -> attached to the RDS database, ingress only from ec2-rds-x
#
# No 0.0.0.0/0 rule exists on the database security group. Only the EC2
# instance can reach the database, and only on the database port.

resource "aws_security_group" "ec2_rds" {
  name        = "${var.project_name}-ec2-rds-x"
  description = "EC2 instance security group. Egress to the RDS security group only on the database port."
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${var.project_name}-ec2-rds-x"
  }
}

resource "aws_security_group" "rds_ec2" {
  name        = "${var.project_name}-rds-ec2-x"
  description = "RDS database security group. Ingress from the EC2 security group only on the database port."
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${var.project_name}-rds-ec2-x"
  }
}

# Internet users -> EC2 instance (SSH, HTTP, HTTPS).
resource "aws_vpc_security_group_ingress_rule" "ec2_ssh" {
  security_group_id = aws_security_group.ec2_rds.id
  description       = "SSH from allowed clients"
  cidr_ipv4         = var.ssh_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "ec2_http" {
  security_group_id = aws_security_group.ec2_rds.id
  description       = "HTTP from the internet"
  cidr_ipv4         = var.http_cidr
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "ec2_https" {
  security_group_id = aws_security_group.ec2_rds.id
  description       = "HTTPS from the internet"
  cidr_ipv4         = var.http_cidr
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

# EC2 instance -> RDS database. The destination is the rds-ec2-x security
# group, not a CIDR block. This is the only egress rule on ec2-rds-x.
resource "aws_vpc_security_group_egress_rule" "ec2_to_rds" {
  security_group_id            = aws_security_group.ec2_rds.id
  description                  = "Database traffic to the RDS security group"
  referenced_security_group_id = aws_security_group.rds_ec2.id
  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
}

# RDS database <- EC2 instance. The source is the ec2-rds-x security group,
# not a CIDR block. The database security group has no egress rules.
resource "aws_vpc_security_group_ingress_rule" "rds_from_ec2" {
  security_group_id            = aws_security_group.rds_ec2.id
  description                  = "Database traffic from the EC2 security group"
  referenced_security_group_id = aws_security_group.ec2_rds.id
  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
}
