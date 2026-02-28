# ============================================================
# variables.tf — Input variables
# ============================================================

variable "aws_region" {
  description = "AWS region where resources will be provisioned"
  type        = string
  default     = "eu-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 KeyPair to enable SSH access. Leave blank to launch without a key pair."
  type        = string
  default     = ""
}
