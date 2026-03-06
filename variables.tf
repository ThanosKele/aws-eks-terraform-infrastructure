variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "cluster_name" {
  default = "thanos-eks-cluster"
}

variable "name" {
    default = "thanos-eks-node"
}