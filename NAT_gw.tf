resource "aws_nat_gateway" "Private_NAT_gw" {
    allocation_id = aws_eip.NAT_EIP.id
  subnet_id = aws_subnet.Private_Subnet.id
  tags = {
    Name = "Task_1_Private_NAT_gw"
  }
  
}

resource "aws_eip" "NAT_EIP" {
  domain = "vpc"
}