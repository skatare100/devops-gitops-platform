output "cluster_name" { value = kind_cluster.devops.name }
output "kubeconfig" { value = kind_cluster.devops.kubeconfig_path }
output "next_step" { value = "helm upgrade --install devops-platform ../helm/devops-platform -n devops-platform --create-namespace" }
