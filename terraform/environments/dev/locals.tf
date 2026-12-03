locals {
  resource_group_name = "rg-${var.project}-${var.environment}-${var.location_short}-${var.instance}"

  common_tags = {
    Project     = "Marketing Agency"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
