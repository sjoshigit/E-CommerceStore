variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "dockerhub_username" {
  description = "Docker Hub username hosting the 5 service images"
  type        = string
  default     = "sjoshiec"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
