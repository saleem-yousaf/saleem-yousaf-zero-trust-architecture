resource "aws_security_group" "app_tier" {
  name        = "${var.environment}-app-tier-sg"
  description = "Application tier least privilege controls"
  vpc_id      = var.app_vpc_id

  ingress {
    description = "HTTPS from approved ingress tier only"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.app_subnet_cidr]
  }

  egress {
    description = "Database access only"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [var.data_subnet_cidr]
  }

  egress {
    description = "Syslog TLS to SIEM collectors"
    from_port   = 6514
    to_port     = 6514
    protocol    = "tcp"
    cidr_blocks = [var.siem_collector_cidr]
  }

  tags = { Name = "${var.environment}-app-tier-sg" }
}

resource "aws_security_group" "data_tier" {
  name        = "${var.environment}-data-tier-sg"
  description = "Data tier restricted access controls"
  vpc_id      = var.app_vpc_id

  ingress {
    description     = "PostgreSQL from app tier only"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.app_tier.id]
  }

  tags = { Name = "${var.environment}-data-tier-sg" }
}
