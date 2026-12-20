resource "aws_iam_role" "mysql" {
  name = "${var.project}-${var.environment}-mysql"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = merge(
    local.common_tags,
    {
        Name= "${var.project}-${var.environment}-mysql"
    }
  )
}

resource "aws_iam_policy" "mysql" {
  name        = "${var.project}-${var.environment}-mysql"
  path        = "/"
  description = "IAM role policy to attach roboshop mysql instances"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = templatefile("${path.module}/mysql-policy.json.tftpl", {
    project = "${var.project}"
    environment = "${var.environment}"
    account_id = "${local.account_id}"
  })

  tags = merge(
    local.common_tags,
    {
        Name= "${var.project}-${var.environment}-mysql"
    }
  )
}


resource "aws_iam_role_policy_attachment" "mysql" {
  role       = aws_iam_role.mysql.name
  policy_arn = aws_iam_policy.mysql.arn
}

resource "aws_iam_instance_profile" "mysql" {
  name = "${var.project}-${var.environment}-mysql"
  role = aws_iam_role.mysql.name
}

# 1. create iam role
resource "aws_iam_role" "rabbitmq" {
  name = "${var.project}-${var.environment}-rabbitmq"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = merge(
    local.common_tags,
    {
        Name= "${var.project}-${var.environment}-rabbitmq"
    }
  )
}

# 2. Create the IAM Policy from the template
resource "aws_iam_policy" "rabbitmq" {
  name        = "${var.project}-${var.environment}-rabbitmq"

  policy = templatefile("${path.module}/rabbitmq-policy.json.tftpl", {
    account_id = "${local.account_id}"
    project = "${var.project}"
    environment = "${var.environment}"
  })
}

# 3. Attach the Policy to the Role
resource "aws_iam_role_policy_attachment" "rabbitmq" {
  role       = aws_iam_role.rabbitmq.name
  policy_arn = aws_iam_policy.rabbitmq.arn
}

# 4. Create iam instance profile 
resource "aws_iam_instance_profile" "rabbitmq" {
  name = "${var.project}-${var.environment}-rabbitmq"
  role = aws_iam_role.rabbitmq.name
}