resource "aws_security_group" "gateway" {
  name   = "${local.prefix}-gateway-sg"
  vpc_id = aws_vpc.main.id
  tags   = { Name = "${local.prefix}-gateway-sg" }

  ingress {
    description = "Kong"
    protocol    = "tcp"
    from_port   = 8000
    to_port     = 8000
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "KongAdmin"
    protocol    = "tcp"
    from_port   = 8001
    to_port     = 8001
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "Konga"
    protocol    = "tcp"
    from_port   = 1337
    to_port     = 1337
    cidr_blocks = [var.admin_cidr]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "application" {
  name   = "${local.prefix}-application-sg"
  vpc_id = aws_vpc.main.id
  tags   = { Name = "${local.prefix}-application-sg" }

  ingress {
    description = "Config"
    protocol    = "tcp"
    from_port   = 8888
    to_port     = 8888
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "Eureka"
    protocol    = "tcp"
    from_port   = 8761
    to_port     = 8761
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "Gateway"
    protocol    = "tcp"
    from_port   = 8997
    to_port     = 8997
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "PLC"
    protocol    = "tcp"
    from_port   = 8998
    to_port     = 8998
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "Telemetry"
    protocol    = "tcp"
    from_port   = 8999
    to_port     = 8999
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "data" {
  name   = "${local.prefix}-data-sg"
  vpc_id = aws_vpc.main.id
  tags   = { Name = "${local.prefix}-data-sg" }

  ingress {
    description     = "Kafka"
    protocol        = "tcp"
    from_port       = 9092
    to_port         = 9092
    security_groups = [aws_security_group.application.id]
  }

  ingress {
    description     = "KafkaInternal"
    protocol        = "tcp"
    from_port       = 29092
    to_port         = 29092
    security_groups = [aws_security_group.application.id]
  }

  ingress {
    description     = "Redis"
    protocol        = "tcp"
    from_port       = 6379
    to_port         = 6379
    security_groups = [aws_security_group.application.id]
  }

  ingress {
    description     = "TimescaleDB"
    protocol        = "tcp"
    from_port       = 5432
    to_port         = 5432
    security_groups = [aws_security_group.application.id]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "monitoring" {
  name   = "${local.prefix}-monitoring-sg"
  vpc_id = aws_vpc.main.id
  tags   = { Name = "${local.prefix}-monitoring-sg" }

  ingress {
    description = "Prometheus"
    protocol    = "tcp"
    from_port   = 9090
    to_port     = 9090
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "Grafana"
    protocol    = "tcp"
    from_port   = 3000
    to_port     = 3000
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}
