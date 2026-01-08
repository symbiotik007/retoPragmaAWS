output "alb_security_group_id" {
  value = aws_security_group.alb.id
}

output "compute_security_group_id" {
  value = aws_security_group.compute.id
}

output "ecs_task_execution_role_arn" {
  value = aws_iam_role.ecs_task_execution.arn
}