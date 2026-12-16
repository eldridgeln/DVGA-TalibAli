# iac-secrets.tf - Production-like Kubernetes & Cloud Infrastructure Demo

resource "kubernetes_secret" "dvga_db_credentials" {
  metadata {
    name      = "dvga-prod-db-secret"
    namespace = "production"
  }

  data = {
    username = "dvga_prod_svc"
    # Actionable Secret #1: Hardcoded DB password in K8s Secret manifest
    password = "Prod_DB_9qT3vL7nX2rK6pM8_Live"
    # Actionable Secret #2: Proprietary internal service token
    internal_auth_token = "dvga_prod_9f8e7d6c5b4a3f2e1d0c9b8a7f6e5d4c"
  }

  type = "Opaque"
}

resource "aws_iam_access_key" "dvga_ci_deployer" {
  user = "dvga-ci-service-account"
  # Actionable Secret #3: Non-EXAMPLE AWS key format (triggers built-in CRITICAL)
  pgp_key = "AKIA8742910482910482"
}

resource "kubernetes_ingress_v1" "dvga_ingress" {
  metadata {
    name = "dvga-api-ingress"
    annotations = {
      # Realistic False-Positive Noise (UUID & SHA256 digest - should NOT block PRs)
      "https://amazonaws.com" = "550e8400-e29b-41d4-a716-446655440000"
      "dvga.io/approved-image-digest"  = "sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
    }
  }

  spec {
    rule {
      host = "api.dvga.internal"
      http {
        path {
          path      = "/graphql"
          path_type = "Prefix"
          backend {
            service {
              name = "dvga-graphql-service"
              port {
                number = 5013
              }
            }
          }
        }
      }
    }
  }
}
