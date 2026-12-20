variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "backend_alb_tags" {
  type = list
  default = {}
}

variable "zone_id" {
  default = "Z07166913431ZYKE9ODG1"
}

variable "domain_name" {
 default = "vardhandaws.online"
}