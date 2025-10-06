data "aws_eks_cluster" "eks" {
  name = aws_eks_cluster.eks.name
}

data "aws_eks_cluster_auth" "eks" {
  name = aws_eks_cluster.eks.name
}

provider "kubernetes" {
  host                   = try(data.aws_eks_cluster.eks.endpoint, "https://localhost")
  cluster_ca_certificate = try(base64decode(data.aws_eks_cluster.eks.certificate_authority[0].data), "")
  token                  = try(data.aws_eks_cluster_auth.eks.token, "")
  
  # Don't fail if cluster doesn't exist
  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "echo"
    args        = [""]
  }
}

provider "helm" {
  kubernetes = {
    host                   = try(data.aws_eks_cluster.eks.endpoint, "https://localhost")
    cluster_ca_certificate = try(base64decode(data.aws_eks_cluster.eks.certificate_authority[0].data), "")
    token                  = try(data.aws_eks_cluster_auth.eks.token, "")
  }
}
