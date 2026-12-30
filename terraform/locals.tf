locals {
  cluster_name = "${var.project_name}-${random_string.suffix.result}-eks"
  vpc_name     = "${var.project_name}-${random_string.suffix.result}-vpc"
}
