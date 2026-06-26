########################################
# Mumbai EBS CSI IAM Role
########################################

module "ebs_csi_primary" {

  source  = "terraform-aws-modules/iam/aws//modules/iam-role-for-service-accounts-eks"
  version = "~> 5.0"

  role_name = "ebs-csi-primary"

  attach_ebs_csi_policy = true

  oidc_providers = {
    main = {
      provider_arn = module.eks_primary.oidc_provider_arn

      namespace_service_accounts = [
        "kube-system:ebs-csi-controller-sa"
      ]
    }
  }
}

########################################
# Singapore EBS CSI IAM Role
########################################

module "ebs_csi_dr" {

  providers = {
    aws = aws.dr
  }

  source  = "terraform-aws-modules/iam/aws//modules/iam-role-for-service-accounts-eks"
  version = "~> 5.0"

  role_name = "ebs-csi-dr"

  attach_ebs_csi_policy = true

  oidc_providers = {
    main = {
      provider_arn = module.eks_dr.oidc_provider_arn

      namespace_service_accounts = [
        "kube-system:ebs-csi-controller-sa"
      ]
    }
  }
}
