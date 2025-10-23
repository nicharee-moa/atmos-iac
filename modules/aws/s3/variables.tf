variable "company_name" {
  type = string
}

variable "project_name" {
  type = string
}

variable "service_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
  validation {
    condition     = can(regex("^(dev|stage|prod)$", var.environment))
    error_message = "Environment must be one of: dev, stage, prod."
  }
}

variable "suffix" {
  type    = string
  default = "001"
  validation {
    condition     = can(regex("^[0-9a-z]{3}$", var.suffix))
    error_message = "Suffix must be exactly 3 chars (a-z0-9)."
  }
}

variable "force_destroy" {
  type    = bool
  default = false
}

variable "tags" {
  type    = map(string)
  default = {}
}
