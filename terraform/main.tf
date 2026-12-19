
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}

provider "helm" {
  kubernetes = {
    config_path = pathexpand("~/.kube/config")
  }
}

resource "helm_release" "hello_kubernetes" {
  name      = "hello-kubernetes"
  namespace = "default"

  chart = "${path.module}/../deploy/helm/hello-kubernetes"

    set = [
    {
      name  = "deployment.container.image.repository"
      value = "hello-kubernetes"
    },
    {
      name  = "deployment.container.image.tag"
      value = "1.11.0"
    },
    {
      name  = "deployment.container.image.pullPolicy"
      value = "IfNotPresent"
    },
    {
      name  = "service.type"
      value = "ClusterIP"
    }
  ]
}
