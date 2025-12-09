
# create EC2 instance
# Where to create - what cloud provider
# use ireland region
# which AMI ID - ami-0c1c30571d2dae5c9 (for ubuntu 22.04 lts)
# type of instance 13.micro
 # public Ip address
 # aws_access/secret_key = do NOT add it in
 # name the instance tech515-alina-tf-1-instance
# create an EC2 instance
# cloud provider is AWS
 
provider "aws" {
    # use Ireland region
    region = "eu-west-1"
}
 


# Security group
resource "aws_security_group" "tech515_allow_ports" {
  name        = "tech515-alina-tf-allow-port-22-3000-80"
  description = "allow-port-22-3000-800"

  # SSH from your IP only
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["46.51.151.131/32"]

  }

  # 3000 
  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP 
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}



# which service/resource
resource "aws_instance" "app_instance" {
 
    # which AMI ID ami-0c1c30571d2dae5c9 (for ubuntu 22.04 lts)
    ami = "ami-0c1c30571d2dae5c9"
 
    # what type of instance to launch
    instance_type = "t3.micro"
 
    # please add a public ip to this instance
    associate_public_ip_address = true

    vpc_security_group_ids = [aws_security_group.tech515_allow_ports.id]

    key_name = "tech515-alina-aws"  

 
    # name the service
    tags = {
        Name = "tech515-alina-tf-first-instance"
    }

}



# terraform init * 2
# terraform plan 
# terraform plan 
# terraform apply 


# terraform destroy





















































#     Using Terraform and Terraform official documentation:

#     - Create an AWS security group named `techXXX-firstname-tf-allow-port-22-3000-80` (`tf` so you know it was created by Terraform)
#         - Allow port 22 from your local machine's IP address only
#         - Allow port 3000 from all
#         - Allow port 80 from all
#     - Modify the EC2 instance created in `main.tf`:
#         - Attach the SSH key to be used with EC2 instance
#         - Use security group you created
#         - Test infrastructure was created as intended (= SSH in)
#     - **Please be ready to share your solution for 9:30am tomorrow**










































































