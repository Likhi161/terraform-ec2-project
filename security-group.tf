# Security group for bastion host
resource "aws_security_group" "bastion_sg" {
    name = "bastion-sg"
    description = "Security group for bastion host"
    vpc_id = aws_vpc.main.id
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "bastion-sg"
    }
}
# Security group for frontend servers
resource "aws_security_group" "frontend_sg" {
    name = "frontend-sg"
    description = "Security group for frontend servers"
    vpc_id = aws_vpc.main.id
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        security_groups = [aws_security_group.bastion_sg.id]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "frontend-sg"
    }
}
# Security group for backend servers
resource "aws_security_group" "backend_sg" {
    name = "backend-sg"
    description = "Security group for backend servers"
    vpc_id = aws_vpc.main.id
    ingress {
        from_port = 4000
        to_port = 4000
        protocol = "tcp"
        security_groups = [aws_security_group.frontend_sg.id]
    }
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        security_groups = [aws_security_group.bastion_sg.id]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "backend-sg"
    }
}
# Security group for database servers
resource "aws_security_group" "database_sg" {
    name = "database-sg"
    description = "Security group for database servers"
    vpc_id = aws_vpc.main.id
    ingress {
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        security_groups = [aws_security_group.backend_sg.id]
    }
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        security_groups = [aws_security_group.bastion_sg.id]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "database-sg"
    }
}
