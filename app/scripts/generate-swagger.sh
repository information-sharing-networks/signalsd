#!/bin/sh

# Generates the three swagger specs from the swag comments.
# Used by make docs, the docker compose app service and air, so the tag lists only need changing here.
#
# - docs/swagger.json (/docs): the client API - the tags clients use to exchange signals
# - docs/admin/swagger.json (/admin-docs): every tag except the UI ones and the client-only ones. A new tag goes here unless it is excluded from ADMIN_API_TAGS
# - docs/ui/swagger.json (/ui-docs): the UI pages and HTMX actions
#

set -e

# run from the app directory, wherever the script is called from
cd "$(dirname "$0")/.."

CLIENT_API_TAGS='OAuth 2.0,User Authentication,User Accounts,Service Accounts,ISN Discovery,Submit Signals,Search Signals,Batches,Operations'
ADMIN_API_TAGS='!HTMX Actions,!UI Pages,!User Accounts,!Service Accounts,!Submit Signals,!Search Signals,!Batches'
UI_TAGS='HTMX Actions,UI Pages'

go tool -modfile=tools/go.mod swag init -g ./cmd/signalsd/main.go --tags "$CLIENT_API_TAGS" --outputTypes json,yaml
go tool -modfile=tools/go.mod swag init -g ./cmd/signalsd/main.go --tags "$ADMIN_API_TAGS" -o ./docs/admin --outputTypes json,yaml
go tool -modfile=tools/go.mod swag init -g ./cmd/signalsd/main.go --tags "$UI_TAGS" -o ./docs/ui --outputTypes json,yaml
