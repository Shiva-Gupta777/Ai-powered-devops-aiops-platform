# GitHub Actions Terraform CI Role

resource "aws_iam_role" "terraform_ci" {
  name        = "GitHubActionsTerraformRole"
  description = "Allows GitHub Actions to run Terraform CI plans"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Federated = "arn:aws:iam::897126535448:oidc-provider/token.actions.githubusercontent.com"
      }

      Action = "sts:AssumeRoleWithWebIdentity"

      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"

          # Preserve the repository identity format
          # verified in the existing ECR role.
          "token.actions.githubusercontent.com:sub" = "repo:Shiva-Gupta777@172577138/Ai-powered-devops-aiops-platform@1468690160:ref:refs/heads/main"
        }
      }
    }]
  })

  tags = {
    Name        = "GitHubActionsTerraformRole"
    Project     = "AI-Powered-DevOps-AIOps-Platform"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

# Permissions required for Terraform CI

resource "aws_iam_role_policy" "terraform_ci" {
  name = "TerraformCIPermissions"
  role = aws_iam_role.terraform_ci.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [

      # Access to Terraform state bucket

      {
        Sid    = "TerraformStateBucketAccess"
        Effect = "Allow"

        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation",
          "s3:GetBucketVersioning"
        ]

        Resource = "arn:aws:s3:::aiops-ecommerce-tfstate-897126535448-ap-south-1"

        Condition = {
          StringLike = {
            "s3:prefix" = [
              "ecommerce/dev/terraform.tfstate",
              "ecommerce/dev/terraform.tfstate.tflock",
              "ecommerce/prod/terraform.tfstate",
              "ecommerce/prod/terraform.tfstate.tflock"
            ]
          }
        }
      },

      # Read Terraform state files

      {
        Sid    = "TerraformStateRead"
        Effect = "Allow"

        Action = [
          "s3:GetObject"
        ]

        Resource = [
          "arn:aws:s3:::aiops-ecommerce-tfstate-897126535448-ap-south-1/ecommerce/dev/terraform.tfstate",
          "arn:aws:s3:::aiops-ecommerce-tfstate-897126535448-ap-south-1/ecommerce/prod/terraform.tfstate"
        ]
      },

      # Manage Terraform lock files only

      {
        Sid    = "TerraformLockManagement"
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = [
          "arn:aws:s3:::aiops-ecommerce-tfstate-897126535448-ap-south-1/ecommerce/dev/terraform.tfstate.tflock",
          "arn:aws:s3:::aiops-ecommerce-tfstate-897126535448-ap-south-1/ecommerce/prod/terraform.tfstate.tflock"
        ]
      },

      # Read-only inspection of AWS infrastructure

      {
        Sid    = "TerraformAWSReadOnly"
        Effect = "Allow"

        Action = [
          "ec2:Describe*"
        ]

        Resource = "*"
      }
    ]
  })
}