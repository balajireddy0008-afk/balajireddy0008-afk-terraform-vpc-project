resource "aws_instance" "Web_Server" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = aws_subnet.Public_Subnet.id
  tags = {
    Name = "Task_1_Web_Server"
  }
  
}

resource "aws_instance" "App_Server" {
  ami = var.ami_id
  instance_type = var.instance_type
  subnet_id = aws_subnet.Private_Subnet.id
  tags = {
    Name = "Task_1_App_Server"
  }
  
}