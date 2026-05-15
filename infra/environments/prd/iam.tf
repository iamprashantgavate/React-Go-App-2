# IAM Role
resource "aws_iam_role" "bastion_role" {
    name = "bastion-admin-role"

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Action = "sts:AssumeRole"
                Effect = "Allow"
                Principal = {
                    Service = "ec2.amazonaws.com"
                }
            }
        ]
    })
}

# Attach Admin Policy
resource "aws_iam_role_policy_attachment" "bastion_admin_policy" {
    role       = aws_iam_role.bastion_role.name
    policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# Instance Profile
resource "aws_iam_instance_profile" "bastion_profile" {
    name = "bastion-instance-profile"
    role = aws_iam_role.bastion_role.name
}

# Output for use in main.tf
output "bastion_instance_profile_name" {
    value = aws_iam_instance_profile.bastion_profile.name
}

# resource "aws_eks_access_entry" "bastion" {
#   cluster_name  = var.eks_cluster_name
#   principal_arn = aws_iam_role.bastion_role.arn
#   type          = "STANDARD"
# }

# resource "aws_eks_access_policy_association" "bastion_admin" {
#   cluster_name  = var.eks_cluster_name
#   policy_arn   = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
#   principal_arn = aws_iam_role.bastion_role.arn

#   access_scope {
#     type = "cluster"
#   }

#   depends_on = [
#     aws_eks_access_entry.bastion
#   ]
# }


# # OpenID Connect Identity Provider for EKS
# resource "aws_iam_openid_connect_provider" "eks_oidc_provider" {
#     url = "https://oidc.eks.${var.region}.amazonaws.com/id/${data.aws_eks_cluster.cluster.id}"
    
#     client_id_list = ["sts.amazonaws.com"]

#     thumbprint_list = ["YOUR_THUMBPRINT_HERE"]
# }

# # Data source to get EKS cluster information
# data "aws_eks_cluster" "cluster" {
#     name = var.eks_cluster_name
# }
