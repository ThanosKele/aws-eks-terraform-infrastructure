module "eks_managed_node_group" {
  source  = "terraform-aws-modules/eks/aws//modules/eks-managed-node-group"
  version = "19.15.3"

  name            = var.name
  cluster_name    = module.eks.cluster_name
  cluster_version = module.eks.cluster_version

  subnet_ids = module.vpc.private_subnets

  cluster_primary_security_group_id = module.eks.cluster_primary_security_group_id
  vpc_security_group_ids            = []

  # Ρυθμίσεις των Μηχανημάτων
  instance_types = ["t3.medium"]
  
  min_size     = 2
  max_size     = 4
  desired_size = 3 # 3 nodes για High Availability

  # Storage για τα nodes
  block_device_mappings = {
    xvda = {
      device_name = "/dev/xvda"
      ebs = {
        volume_size           = 20
        volume_type           = "gp3"
        iops                  = 3000
        throughput            = 125
        delete_on_termination = true
      }
    }
  }

  tags = {
    Environment = "training"
    Terraform   = "true"
  }
}