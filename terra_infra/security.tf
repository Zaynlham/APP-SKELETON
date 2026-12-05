resource "aws_security_group" "app" {
  name = "${var.project_name}-${var.environment}-sg"
  description = "Allow application traffic"
  vpc_id = data.aws_vpc.default.id

  ingress {
    description = "Node application"
    from_port = var.app_port
    to_port = var.app_port
    protocol = "tcp"
    cidr_blocks = [var.allowed_app_cidr]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-sg"
    Project = var.project_name
    Environment = var.environment
    ManagedBy = "Terraform"
  }
}
