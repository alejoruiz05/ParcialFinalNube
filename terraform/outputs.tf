
output "alb_url" {
  description = "URL publica de la aplicacion"
  value       = "http://${aws_lb.app.dns_name}"
}

output "alb_dns" {
  description = "DNS del balanceador"
  value       = aws_lb.app.dns_name
}

output "ecr_url" {
  description = "Repositorio de imagenes Docker"
  value       = aws_ecr_repository.app.repository_url
}

output "ecs_cluster" {
  description = "Nombre del cluster ECS"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service" {
  description = "Nombre del servicio ECS"
  value       = var.enable_service ? aws_ecs_service.app[0].name : "Pendiente"
}

output "pipeline_name" {
  description = "Nombre del pipeline"
  value       = aws_codepipeline.app.name
}

output "connection_arn" {
  description = "Conexion con GitHub"
  value       = aws_codestarconnections_connection.github.arn
}

output "target_group_arn" {
  description = "ARN del Target Group"
  value       = aws_lb_target_group.app.arn
}
