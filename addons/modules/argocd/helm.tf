resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "3.35.4"
  namespace        = "argocd"
  create_namespace = true

  set = [{
    name  = "server.service.type"
    value = "ClusterIP"
    },
    { name = "configs.params.server.insecure"
    value = "true" },
    {
      name  = "redis.ha.enabled"
      value = "false"
    },
    {
      name  = "controller.replicas"
      value = "1"
    },
    { name  = "server.replicas"
      value = "1"
      }, {
      name  = "repoServer.replicas"
      value = "1"
    }
  ]
}