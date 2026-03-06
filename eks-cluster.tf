data "aws_caller_identity" current {}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "19.15.3"

  cluster_name    = var.cluster_name
  cluster_version = "1.31" 

  vpc_id                         = module.vpc.vpc_id
  subnet_ids                     = module.vpc.private_subnets
  cluster_endpoint_public_access = true # Για να μπορούμε να το δούμε από το PC μας

  # 1. Ενεργοποίηση Logging για Audit και Security
  cluster_enabled_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]

  # 2. IAM Roles for Service Accounts (IRSA) - Απαραίτητο για security στα pods
  enable_irsa = true

  # 3. Security Group Rules (Best Practice: Least Privilege)
  node_security_group_additional_rules = {
    ingress_self_all = {
      description = "Node to node all ports/protocols"
      protocol    = "-1"
      from_port   = 0
      to_port     = 0
      type        = "ingress"
      self        = true
    }
  }

  # Ενεργοποίηση KMS Encryption για τα Kubernetes Secrets
  create_kms_key = true
  cluster_encryption_config = {
    resources = ["secrets"]
  }

  # Ορίζουμε ποιος μπορεί να διαχειρίζεται το κλειδί (εσύ)
  kms_key_administrators = [data.aws_caller_identity.current.arn]

  # Το EKS θα διαχειρίζεται αυτόματα τα IAM roles
  create_iam_role          = true
  iam_role_name            = "${var.cluster_name}-role"
  
  tags = {
    Environment = "production-ready"
    Project     = "thanos-eks"
    ManagedBy   = "Terraform"
  }  
}