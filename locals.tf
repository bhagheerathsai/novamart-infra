locals {
  common_tags = {
    company     = var.company
    project     = var.project
    environment = var.environment
    billing     = var.billing-code
  }
  prefix = "${var.project}-${var.environment}"
}

