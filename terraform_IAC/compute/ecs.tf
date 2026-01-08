resource "aws_ecs_cluster" "main" {
  name = "${var.project}-ecs-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = {
    Name    = "${var.project}-ecs-cluster"
    Project = var.project
  }
}

resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.project}"
  retention_in_days = 7
}

resource "aws_ecs_task_definition" "app" {
  family                   = "${var.project}-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = data.terraform_remote_state.security.outputs.ecs_task_execution_role_arn

  container_definitions = jsonencode([
    {
      name  = "app"
      image = "nginx:latest"

      portMappings = [
        {
          containerPort = 80
          protocol      = "tcp"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = aws_cloudwatch_log_group.ecs.name
          awslogs-region        = var.region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}

resource "aws_ecs_service" "app" {
  name            = "${var.project}-service"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.app.arn
  launch_type     = "FARGATE"
  desired_count   = 1

  network_configuration {
    subnets         = data.terraform_remote_state.network.outputs.private_subnet_ids
    security_groups = [
      data.terraform_remote_state.security.outputs.compute_security_group_id
    ]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = data.terraform_remote_state.edge.outputs.target_group_arn
    container_name   = "app"
    container_port   = 80
  }

  depends_on = [
    data.terraform_remote_state.edge
  ]

  tags = {
    Name    = "${var.project}-service"
    Project = var.project
  }
}