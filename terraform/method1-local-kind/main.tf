locals {
  environments = toset(["dev", "qa", "perf", "uat", "pre-prod", "prod"])
}

resource "kubernetes_namespace" "cap09_envs" {
  for_each = local.environments

  metadata {
    name = "cap09-${each.key}"
    labels = {
      project     = "cap09-devopsified-mern"
      environment = each.key
      managed-by  = "terraform"
      owner       = "srinutechguru"
    }
  }
}
