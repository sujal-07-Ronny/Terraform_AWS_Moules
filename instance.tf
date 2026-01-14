module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "2.21.0"

  name           = "module-ec2-instance"
  ami            = "ami-07ff62358b87c7116"
  instance_type  = "t3.micro"
  subnet_id      = module.vpc.public_subnets[0]
}
