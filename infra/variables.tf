variable "location" {
  type    = string
  default = "westcentralus"
}

variable "enable_eventgrid_subscription" {
  type    = bool
  default = true
}

variable "subscription_id" {
  type = string
}

variable "suffix" {
  type    = string
  default = "XdcFUXF9"
}

variable "alert_email" {
  description = "Email for rotation failure alerts"
  type        = string
}
