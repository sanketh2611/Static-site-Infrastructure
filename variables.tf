variable "site_bucket_name" {
  default = "esc-site-static"
}

variable "logs_bucket_name" {
  default = "esc-site-logs"
}

variable "env" {
  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "The environment must be one of: dev, staging, prod."
  }
}
