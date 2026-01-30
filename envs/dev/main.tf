provider "aws" {
  region = "us-east-1"
}

module "orders_service" {
  source = "../../modules/service_infra"

  service_name = "orders-service"
  team_name    = "payments"
}
