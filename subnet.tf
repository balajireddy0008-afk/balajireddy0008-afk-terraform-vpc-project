resource "aws_subnet" "Public_Subnet" {
  vpc_id = aws_vpc.Task_1_VPC.id
  cidr_block = "192.168.1.0/24"
  tags = {
    Name = "Task_1_Public_Subnet"
  }
  
}

resource "aws_subnet" "Private_Subnet" {
  vpc_id = aws_vpc.Task_1_VPC.id
  cidr_block = "192.168.2.0/24"
    tags = {
        Name = "Task_1_Private_Subnet"
    }
  
}
