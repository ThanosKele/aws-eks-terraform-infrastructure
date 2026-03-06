output "cluster_endpoint" {
  description = "Το API endpoint του EKS cluster"
  value       = module.eks.cluster_endpoint
}

output "load_balancer_hostname" {
  description = "Το URL της εφαρμογής (ELB)"
  value       = "Πάρε το External IP από την εντολή: kubectl get svc -n showcase"
}

output "region" {
  description = "Η περιοχή που έγινε το deployment"
  value       = var.region
}