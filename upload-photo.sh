#!/usr/bin/env bash
# A stand-in for the app: in a real project, this is where your integration
# tests would run and write their data. Run it from the directory Terraform
# deployed from.
set -euo pipefail

account="$(terraform output -raw storage_account_name)"
container="$(terraform output -raw uploads_container_name)"

locally run az storage blob upload \
  --connection-string "$(locally storage connection-string --account "$account")" \
  --container-name "$container" \
  --name holiday.jpg \
  --data "a photo from the beach" \
  --overwrite \
  --only-show-errors
