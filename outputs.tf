output "region" {
  description = "AWS Region containing all resources."
  value       = var.region
}

output "availability_zone" {
  description = "Availability Zone shared by the EC2 instance and the RDS database."
  value       = local.primary_az
}

output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "public_subnet_id" {
  description = "ID of the public subnet that hosts the EC2 instance."
  value       = aws_subnet.public.id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets used by the RDS DB subnet group."
  value       = aws_subnet.private[*].id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.this.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.this.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS name of the EC2 instance."
  value       = aws_instance.this.public_dns
}

output "ec2_security_group_id" {
  description = "ID of the ec2-rds-x security group attached to the EC2 instance."
  value       = aws_security_group.ec2_rds.id
}

output "rds_security_group_id" {
  description = "ID of the rds-ec2-x security group attached to the RDS database."
  value       = aws_security_group.rds_ec2.id
}

output "db_identifier" {
  description = "RDS instance identifier."
  value       = aws_db_instance.this.identifier
}

output "db_endpoint" {
  description = "RDS connection endpoint (private; reachable only from the EC2 instance)."
  value       = aws_db_instance.this.endpoint
}

output "db_port" {
  description = "Port the RDS database listens on."
  value       = aws_db_instance.this.port
}

output "db_master_user_secret_arn" {
  description = "ARN of the Secrets Manager secret holding the RDS master credentials."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
  sensitive   = true
}
