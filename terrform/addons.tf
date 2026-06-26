########################################
# MUMBAI CLUSTER ADDONS
########################################

resource "aws_eks_addon" "primary_coredns" {

  cluster_name = module.eks_primary.cluster_name

  addon_name = "coredns"

  depends_on = [
    module.eks_primary
  ]
}

resource "aws_eks_addon" "primary_kubeproxy" {

  cluster_name = module.eks_primary.cluster_name

  addon_name = "kube-proxy"

  depends_on = [
    module.eks_primary
  ]
}

resource "aws_eks_addon" "primary_vpc_cni" {

  cluster_name = module.eks_primary.cluster_name

  addon_name = "vpc-cni"

  depends_on = [
    module.eks_primary
  ]
}

resource "aws_eks_addon" "primary_ebs_csi" {

  cluster_name = module.eks_primary.cluster_name

  addon_name = "aws-ebs-csi-driver"

  service_account_role_arn = module.ebs_csi_primary.iam_role_arn

  depends_on = [
    module.ebs_csi_primary
  ]
}

########################################
# SINGAPORE CLUSTER ADDONS
########################################

resource "aws_eks_addon" "dr_coredns" {

  provider = aws.dr

  cluster_name = module.eks_dr.cluster_name

  addon_name = "coredns"

  depends_on = [
    module.eks_dr
  ]
}

resource "aws_eks_addon" "dr_kubeproxy" {

  provider = aws.dr

  cluster_name = module.eks_dr.cluster_name

  addon_name = "kube-proxy"

  depends_on = [
    module.eks_dr
  ]
}

resource "aws_eks_addon" "dr_vpc_cni" {

  provider = aws.dr

  cluster_name = module.eks_dr.cluster_name

  addon_name = "vpc-cni"

  depends_on = [
    module.eks_dr
  ]
}

resource "aws_eks_addon" "dr_ebs_csi" {

  provider = aws.dr

  cluster_name = module.eks_dr.cluster_name

  addon_name = "aws-ebs-csi-driver"

  service_account_role_arn = module.ebs_csi_dr.iam_role_arn

  depends_on = [
    module.ebs_csi_dr
  ]
}
