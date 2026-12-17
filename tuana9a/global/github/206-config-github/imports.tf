# import {
#   to = module.repo["helm-charts"].github_branch_default.this
#   id = "helm-charts"
# }

# import {
#   to = module.repo["docker-images"].github_repository.this
#   id = "docker-images"
# }

# import {
#   to = module.repo["docker-images"].github_branch_default.this
#   id = "docker-images"
# }

import {
  to = module.repo["Cinema"].github_repository.this
  id = "Cinema"
}

import {
  to = module.repo["Cinema"].github_branch_default.this[0]
  id = "Cinema"
}

# import {
#   to = module.repo["kp"].github_repository.this
#   id = "kp"
# }

# import {
#   to = module.repo["kp"].github_branch_default.this
#   id = "kp"
# }

# import {
#   to = module.repo["dkhptd"].github_repository.this
#   id = "dkhptd"
# }

# import {
#   to = module.repo["dkhptd"].github_branch_default.this
#   id = "dkhptd"
# }

# import {
#   to = module.repo["web"].github_repository.this
#   id = "web"
# }

# import {
#   to = module.repo["web"].github_branch_default.this
#   id = "web"
# }

# import {
#   to = module.repo["spring-mongo-query-resolver"].github_repository.this
#   id = "spring-mongo-query-resolver"
# }

# import {
#   to = module.repo["spring-mongo-query-resolver"].github_branch_default.this
#   id = "spring-mongo-query-resolver"
# }

import {
  id = "html2image-server:tuana91a"
  to = module.repo["html2image-server"].github_repository_collaborator.this["tuana91a"]
}

