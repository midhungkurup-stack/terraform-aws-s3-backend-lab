variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-2"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

variable "my_ip" {
  description = "Allowed IP for SSH"
  type        = string
  default     = "59.88.87.93/32"
}
