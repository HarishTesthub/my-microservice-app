output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = aws_eks_cluster.this.endpoint
}

output "cluster_certificate_authority_data" {
  description = "Base64 encoded certificate authority data"
  value       = aws_eks_cluster.this.certificate_authority[0].data
}

output "cluster_vpc_id" {
  description = "VPC ID for the EKS cluster"
  value       = aws_vpc.eks_vpc.id
}

output "node_group_role_arn" {
  description = "IAM role ARN attached to EKS node group"
  value       = aws_iam_role.eks_node_role.arn
}
