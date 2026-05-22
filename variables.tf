variable "aws_region" {
    type = string
    default = "ap-south-1"
}
variable "instance_type" {
    type = string
    default = "t2.micro"
}
variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}
variable "key_name" {
    type = string
}
variable "subnets" {
    type = map(object({
        cidr = string
        az = string
    }))
    default = {
        public_subnet_1 = {
            cidr = "10.0.1.0/24"
            az = "ap-south-1a"
        }
        public_subnet_2 = {
            cidr = "10.0.2.0/24"
            az = "ap-south-1b"
        }
        private_app_subnet_1 = {
            cidr = "10.0.3.0/24"
            az = "ap-south-1a"
        }
        private_app_subnet_2 = {
            cidr = "10.0.4.0/24"
            az = "ap-south-1b"
        }
        private_db_subnet_1 = {
            cidr = "10.0.5.0/24"
            az = "ap-south-1a"
        }
        private_db_subnet_2 = {
            cidr = "10.0.6.0/24"
            az = "ap-south-1b"
        }   
    }
}