output "ecr_repository_url" { value = aws_ecr_repository.app.repository_url }
output "ec2_instance_id" { value = aws_instance.app.id }
output "ec2_public_ip" { value = aws_instance.app.public_ip }
output "application_url" {
  value = "http://${aws_instance.app.public_ip}:${var.app_port}"
}
output "cloudwatch_log_group" { value = aws_cloudwatch_log_group.app.name }

output "github_actions_role_arn" {
  description = "IAM role assumed by GitHub Actions through OIDC"
  value       = aws_iam_role.github_actions.arn
}
