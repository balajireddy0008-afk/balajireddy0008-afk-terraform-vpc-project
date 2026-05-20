resource "aws_vpc" "Task_1_VPC" {
  cidr_block = "192.168.0.0/16"
  tags = {
    Name = "Task_1_VPC"
  }
  
}