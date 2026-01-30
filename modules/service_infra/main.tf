# -------------------------
# ECR Repository
# -------------------------
resource "aws_ecr_repository" "this" {
  name = var.service_name

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Service = var.service_name
    Team    = var.team_name
  }
}

# -------------------------
# IAM Role for EKS Service
# -------------------------
resource "aws_iam_role" "this" {
  name = "${var.service_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# -------------------------
# IAM Policy
# -------------------------
resource "aws_iam_policy" "this" {
  name = "${var.service_name}-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "logs:*"
        ]
        Resource = "*"
      }
    ]
  })
}

# -------------------------
# Attach Policy to Role
# -------------------------
resource "aws_iam_role_policy_attachment" "this" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.this.arn
}
