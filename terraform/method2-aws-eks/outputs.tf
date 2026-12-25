output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "ssm_jump_instance_id" {
  value = aws_instance.jump_server.id
}

output "ecr_backend_url" {
  value = aws_ecr_repository.backend.repository_url
}

output "ecr_frontend_url" {
  value = aws_ecr_repository.frontend.repository_url
}

output "alb_controller_role_arn" {
  value = module.lb_controller_irsa.iam_role_arn
}
