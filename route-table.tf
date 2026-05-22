# Public Route Table
resource "aws_route_table" "rt-public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "public-route-table"
  }
}
# Route Table Associations for Public Subnets
resource "aws_route_table_association" "public_subnet_1_assoc" {
  for_each = {
    for key, value in var.subnets :
    key => value
    if strcontains(key, "public")
  }
  subnet_id = aws_subnet.subnets[each.key].id
  route_table_id = aws_route_table.rt-public.id
}
# Private Route Table
resource "aws_route_table" "rt-private" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw.id
  }
  tags = {
    Name = "private-route-table"
  }
}
# Route Table Associations for Private Subnets
resource "aws_route_table_association" "private_subnet_assoc" {
  for_each = {
    for key, value in var.subnets :
    key => value
    if !strcontains(key, "public")
  }
  subnet_id = aws_subnet.subnets[each.key].id
  route_table_id = aws_route_table.rt-private.id
}