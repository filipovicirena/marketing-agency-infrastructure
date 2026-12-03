
variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "northeurope"
}

variable "location_short" {
  description = "Short Azure region identifier used in resource names"
  type        = string
  default     = "ne"
}

variable "project" {
  description = "Project identifier used in resource names"
  type        = string
  default     = "mkt"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "instance" {
  description = "Resource instance number"
  type        = string
  default     = "001"
}
