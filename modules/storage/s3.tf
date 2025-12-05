resource "aws_s3_bucket" "s3" {
  bucket = "my-test-bucket-module-0512"

  tags = {
    Name        = "My-bucket"
    Environment = "Dev"
  }
}