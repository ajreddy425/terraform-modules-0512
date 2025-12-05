module "vpc"{
    source = "./modules/networking"
    vpc_cidr = "10.0.0.0/16"
    subnet_cidr = "10.0.0.0/24"
}

module "s3"{
    source = "./modules/storage"
}

// for each and every module to initialize you need ti give the 
// terraform init command

# module "ec2"{
#     source = "./modules/compute"
#     subnet_id = module.vpc.subnet_id
# }

# module "vpc" (your networking module) should have an output called subnet_id defined in its outputs file (e.g., modules/networking/outputs.tf).
# The subnet_id output exposes the subnet resource ID created in the networking module.
# In the ec2 module block, you pass this output as the value for the subnet_id variable.

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "single-instance"
  instance_type = "t2.micro"
  monitoring    = true
  subnet_id     = module.vpc.subnet_id
  create_security_group = true
  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}