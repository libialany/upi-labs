locals {
  tags = {
    Project   = var.project_name
    ManagedBy = "Terraform"
  }

  # RDS requires subnets in at least two Availability Zones. The EC2 instance
  # and the RDS instance are both placed in the first (primary) zone so they
  # share the same VPC and Availability Zone.
  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    length(var.private_subnet_cidrs),
  )

  primary_az = local.availability_zones[0]
}
