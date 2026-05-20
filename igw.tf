resource "aws_internet_gateway" "Public_IGW" {
  vpc_id = aws_vpc.Task_1_VPC.id
  tags = {
    Name = "Task_1_Public_IGW"
  }
  
}
