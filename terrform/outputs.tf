output "primary_cluster_name" {
  value = module.eks_primary.cluster_name
}

output "primary_cluster_endpoint" {
  value = module.eks_primary.cluster_endpoint
}

output "dr_cluster_name" {
  value = module.eks_dr.cluster_name
}

output "dr_cluster_endpoint" {
  value = module.eks_dr.cluster_endpoint
}

