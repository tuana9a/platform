resource "google_service_account" "terraform_service_usage_admin" {
  account_id = "terraform-service-usage-admin"
}

moved {
  from = google_project_iam_member.terraform_service_usage_admin_1
  to   = google_project_iam_member.terraform_service_usage_admin["0"]
}

resource "google_project_iam_member" "terraform_service_usage_admin" {
  project = "tuana9a"

  for_each = { for i, v in [
    "roles/serviceusage.serviceUsageAdmin",
    "roles/browser",
  ] : i => v }

  role   = each.value
  member = "serviceAccount:${google_service_account.terraform_service_usage_admin.email}"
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