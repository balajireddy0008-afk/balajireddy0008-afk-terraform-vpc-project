resource "aws_route_table" "Public_RT" {
    vpc_id = aws_vpc.Task_1_VPC.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.Public_IGW.id
    }
    tags = {
        Name = "Task_1_Public_RT"
    }
  
}
resource "aws_route_table" "Private_RT" {
    vpc_id = aws_vpc.Task_1_VPC.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_nat_gateway.Private_NAT_gw.id
    }
    tags = {
        Name = "Task_1_Private_RT"
    }
  
}

resource "aws_route_table_association" "Public_RT_Association" {

    route_table_id = aws_route_table.Public_RT.id
    subnet_id = aws_subnet.Public_Subnet.id
   
}

resource "aws_route_table_association" "Private_RT_Association" {

route_table_id = aws_route_table.Private_RT.id
subnet_id = aws_subnet.Private_Subnet.id
}
