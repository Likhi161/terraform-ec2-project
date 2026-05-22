# =========================
# VPC OUTPUT
# =========================

output "vpc_id" {

  value = aws_vpc.main.id
}

# =========================
# SUBNET IDS
# =========================

output "subnet_ids" {

  value = {

    for key, subnet in aws_subnet.subnets :

    key => subnet.id
  }
}

# =========================
# INTERNET GATEWAY
# =========================

output "internet_gateway_id" {

  value = aws_internet_gateway.igw.id
}

# =========================
# NAT GATEWAY
# =========================

output "nat_gateway_id" {

  value = aws_nat_gateway.nat_gw.id
}

# =========================
# BASTION HOST
# =========================

output "bastion_public_ip" {

  value = aws_instance.bastion.public_ip
}

output "bastion_private_ip" {

  value = aws_instance.bastion.private_ip
}

# =========================
# SECURITY GROUP IDS
# =========================

output "bastion_sg_id" {

  value = aws_security_group.bastion_sg.id
}

output "frontend_sg_id" {

  value = aws_security_group.frontend_sg.id
}

output "backend_sg_id" {

  value = aws_security_group.backend_sg.id
}

output "database_sg_id" {

  value = aws_security_group.database_sg.id
}