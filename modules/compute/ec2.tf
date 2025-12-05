resource "aws_instance" "web" {
  ami           = "ami-0fa3fe0fa7920f68e"
  instance_type = "t2.micro"
  subnet_id = var.subnet_id

  tags = {
    Name = "HelloWorld"
  }
}

