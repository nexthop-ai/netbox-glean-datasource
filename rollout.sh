#!/bin/bash
set -ex
cd "$(dirname "$0")"
git pull --rebase
docker build -t harbor.sw.internal.nexthop.ai/apps/netbox-glean-datasource:prod .
docker push harbor.sw.internal.nexthop.ai/apps/netbox-glean-datasource:prod
kubectl --context=prod -n netbox-glean delete pod netbox-glean-datasource-0
