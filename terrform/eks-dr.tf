module "eks_dr" {

  providers = {
    aws = aws.dr
  }

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = "dr-eks"
  cluster_version = "1.31"

  enable_cluster_creator_admin_permissions = true

  cluster_endpoint_public_access = true

  vpc_id = aws_vpc.dr_vpc.id

  subnet_ids = [
    aws_subnet.dr_private_a.id,
    aws_subnet.dr_private_b.id
  ]

  eks_managed_node_groups = {

    worker = {

      desired_size = 1
      min_size     = 1
      max_size     = 2

      instance_types = ["t3.small"]

      capacity_type = "ON_DEMAND"
    }

  }

  tags = {
    Environment = "Disaster-Recovery"
    Project     = "DR-EKS"
  }
}

