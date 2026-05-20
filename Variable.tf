variable "ami_id" {
  description = "The ID of the AMI to use for the EC2 instance"
  default = "ami-09ed39e30153c3bf9"
  type        = string
  
}
variable "instance_type" {
  description = "The type of the EC2 instance"
  default = "t3.micro"
  type        = string
}
variable "Public_Subnet_id" {
  description = "The CIDR block for the public subnet"
  default = "aws_subnet.Public_Subnet.id"
  type = string
  
}
variable "Private_Subnet_id" {
  description = "The CIDR block for the private subnet"
  default = "aws_subnet.Private_Subnet.id"
  type = string
  
}