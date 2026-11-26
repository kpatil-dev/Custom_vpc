resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  
  tags = {
    Name = "project-custom-vpc"  # this the name u want to give to your vpc
  }
} #now created a vpc 

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.public_subnet_cidr
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true    #assign public ip to the subnet This setting alone does not make a subnet public. A route to an Internet Gateway is also necessary for direct internet connectivity.
    
    tags = {
      Name = "public_subnet"
    }
}
 
resource "aws_subnet"  "private_subnet"{
    vpc_id = aws_vpc.my_vpc.id
    cidr_block = var.private_subnet_cidr
    availability_zone = "ap-south-1b"
   
   tags = {
 Name = "private_subnet" }
}
 resource "aws_internet_gateway" "igw"{
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "igw-main"
  }
} #it will create and attached igw to vpc

resource "aws_route_table" "public" {
 vpc_id = aws_vpc.my_vpc.id

 route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
 }  
  tags = {
    Name = "public_route"
  }
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.my_vpc.id

  #this is private route so no route to igw
tags = {
    Name = "private_route"
}
}
resource "aws_route_table_association" "public" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
    subnet_id = aws_subnet.private_subnet.id
    route_table_id = aws_route_table.private.id
  
}

resource "aws_security_group" "public_sg" {
  name = "public-sg"
  description = "security group for public ec2"
  vpc_id = aws_vpc.my_vpc.id

ingress {
    description = "ssh from ip"
    from_port   =   22
    to_port     =   22
    protocol    = "TCP"
    cidr_blocks =  [var.ssh_allowed_cidr]

}
ingress {
    description = "HTTP from internet"
    from_port = 80 
    to_port  = 80
    protocol = "TCP"
    cidr_blocks  = ["0.0.0.0/0"]
}

egress {
    description = "allow all outbound ipv4"
    from_port  = 0
    to_port =   0
    protocol   =   -1
    cidr_blocks = ["0.0.0.0/0"]

 }
 tags = {
    Name = "public-sg"
}
}
 resource "aws_security_group" "private_sg" {
    name ="private-sg"
    description = "this is private sg"
    vpc_id = aws_vpc.my_vpc.id

    ingress {
        description     =   "ssh only from public ec2 sg"
        from_port       =   22
        to_port         =   22
        protocol        =   "TCP"
        security_groups = [aws_security_group.public_sg.id]

    }

  egress {
    description = "allow all outbound ipv4 "
    from_port   =   0
    to_port     =   0
    protocol    =   "-1"
    cidr_blocks = ["0.0.0.0/0"]
   }
  
   tags = {
    Name = "private-sg"
  }
 }
 
 #aws key pair
 resource "aws_key_pair" "project_key" {
   key_name = var.key_name
   public_key = file("~/.ssh/project02-key.pub")

   tags = {
     Name = "project-key"
   }
 }
# Find latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "public" {
  ami = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  key_name = aws_key_pair.project_key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "project-public-ec2"
  }
}

resource "aws_instance" "private" {
    ami = data.aws_ami.amazon_linux.id
    instance_type = var.instance_type
    subnet_id = aws_subnet.private_subnet.id
    vpc_security_group_ids = [aws_security_group.private_sg.id]
    key_name = aws_key_pair.project_key.key_name

    associate_public_ip_address = false
  
 tags = {
   Name = "project-private-ec2"
 }
}

output "aws_instance_public_ip" {
   value = aws_instance.public.public_ip
  
}
output "private_ec2_private_ip" {
    value = aws_instance.private.private_ip
  
}