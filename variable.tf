variable "region" {
  default = "us-east-1"
}
variable "project_name" {
  default = "3-tier"
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
variable "private-1-cidr" {
  default = "10.0.0.0/20"
}
variable "private-2-cidr" {
  default = "10.0.16.0/20"
}
variable "public-cidr" {
  default = "10.0.32.0/20"
}
variable "az-1" {
  default = "us-east-1a"
}
variable "az-2" {
  default = "us-east-1b"
}
variable "az-3" {
  default = "us-east-1c"
}
variable "IGW-cidr" {
  default = "0.0.0.0/0"
}
variable "ami" {
  default = "ami-068c0051b15cdb816"
}
variable "instance_type" {
  default = "t2.micro"
}
variable "key_name" {
  default = "north-v-key"
}
