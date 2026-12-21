resource "google_service_account" "terraform_service_usage_admin" {
  account_id = "terraform-service-usage-admin"
}

resource "google_project_iam_member" "terraform_service_usage_admin_1" {
  project = "tuana9a"
  role    = "roles/serviceusage.serviceUsageAdmin"
  member  = "serviceAccount:${google_service_account.terraform_service_usage_admin.email}"
}

resource "google_service_account_iam_member" "terraform_service_usage_admin_user" {
  for_each = { for i, v in [
    "serviceAccount:${google_service_account.github_platform_runner.email}",
    "user:tuana9a@gmail.com"
  ] : i => v }

  service_account_id = google_service_account.terraform_service_usage_admin.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = each.value
}