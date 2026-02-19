# Déclaration du provider GitHub
provider "github" {
  token = var.github_token
  owner = "ClementidesAlexis"
}

# Création du repository
resource "github_repository" "mon_repo" {
  name        = "infra-auto"
  description = "Repository créé via Terraform pour gérer l'infrastructure"
  visibility  = "private"   # ou "public"
  has_issues  = true
  has_wiki    = true
  auto_init   = true        # initialise avec un README
}

# Ajout d’un collaborateur
resource "github_repository_collaborator" "alexis" {
  repository = github_repository.mon_repo.name
  username   = "ClementidesAlexis"
  permission = "push"   # options : pull, triage, push, maintain, admin
}

# Ajout d’un collaborateur
resource "github_repository_collaborator" "teacher" {
  repository = github_repository.mon_repo.name
  username   = "theophilegarin@hotmail.com"
  permission = "push"   # options : pull, triage, push, maintain, admin
}

# Variable pour le token
variable "github_token" {
  description = "Token GitHub avec droits repo"
  type        = string
  sensitive   = true
}
