#!/usr/bin/env bash
# Verifies that each chart's values.schema.json actually rejects invalid values.
# For every "bad" override we assert `helm template` FAILS; for the defaults we
# assert it SUCCEEDS. Run from the repo root: ./scripts/test-schema.sh
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

fails=0

# assert_reject <chart> <description> <helm --set args...>
assert_reject() {
  local chart="$1" desc="$2"; shift 2
  if helm template t "charts/$chart" "$@" >/dev/null 2>&1; then
    echo "  ✗ FAIL: [$chart] schema accepted invalid value ($desc)"
    fails=$((fails + 1))
  else
    echo "  ✓ rejected: [$chart] $desc"
  fi
}

# assert_accept <chart> [helm --set args...]  (defaults must validate)
assert_accept() {
  local chart="$1"; shift
  if helm template t "charts/$chart" "$@" >/dev/null 2>&1; then
    echo "  ✓ accepted: [$chart] default values"
  else
    echo "  ✗ FAIL: [$chart] default values rejected by schema"
    fails=$((fails + 1))
  fi
}

echo "Building umbrella chart dependencies..."
helm dependency build charts/hatchet-stack >/dev/null
helm dependency build charts/hatchet-ha >/dev/null
helm dependency build charts/brickie >/dev/null

echo "hatchet-api:"
assert_accept hatchet-api
assert_reject hatchet-api "replicaCount not an integer"      --set replicaCount=notanumber
assert_reject hatchet-api "image.pullPolicy not in enum"     --set image.pullPolicy=Bogus
assert_reject hatchet-api "service.type not in enum"         --set service.type=Sideways
assert_reject hatchet-api "migrationJob.backoffLimit < 0"    --set migrationJob.backoffLimit=-1
assert_reject hatchet-api "setupJob.enabled not a boolean"   --set setupJob.enabled=maybe

echo "hatchet-frontend:"
assert_accept hatchet-frontend
assert_reject hatchet-frontend "replicaCount not an integer" --set replicaCount=lots
assert_reject hatchet-frontend "image.pullPolicy not in enum" --set image.pullPolicy=Bogus
assert_reject hatchet-frontend "service.type not in enum"    --set service.type=Sideways

echo "hatchet-stack:"
assert_accept hatchet-stack
assert_reject hatchet-stack "api.replicaCount not an integer" --set api.replicaCount=two
assert_reject hatchet-stack "sharedConfig.enabled not a boolean" --set sharedConfig.enabled=yes
assert_reject hatchet-stack "caddy.image.pullPolicy not in enum" --set caddy.image.pullPolicy=Bogus

echo "hatchet-ha:"
assert_accept hatchet-ha
assert_reject hatchet-ha "grpc.replicaCount not an integer"  --set grpc.replicaCount=two
assert_reject hatchet-ha "sharedConfig.enabled not a boolean" --set sharedConfig.enabled=yes
assert_reject hatchet-ha "scheduler.replicaCount < 0"        --set scheduler.replicaCount=-1

echo "brickie:"
assert_accept brickie --set hatchet.token=x
assert_reject brickie "a token is required"               --set hatchet.token=
assert_reject brickie "sandbox.runtime empty"             --set hatchet.token=x --set sandbox.runtime=
assert_reject brickie "sandbox.initContainers entry without image" --set hatchet.token=x --set sandbox.initContainers[0].name=check
assert_accept brickie --set hatchet.token=x --set sandbox.initContainers[0].name=check --set sandbox.initContainers[0].image=busybox:1.37 --set sandbox.initContainers[0].command[0]=sh
rendered=$(helm template brickie charts/brickie --set hatchet.token=x --set sandbox.initContainers[0].name=check --set sandbox.initContainers[0].image=busybox:1.37 --set sandbox.initContainers[0].command[0]=sh 2>/dev/null | grep -A1 'name: BRICKIE_SANDBOX_INIT_CONTAINERS' | tail -1)
if [ "$rendered" = '              value: "[{\"command\":[\"sh\"],\"image\":\"busybox:1.37\",\"name\":\"check\"}]"' ]; then
  echo "  ✓ rendered: [brickie] sandbox.initContainers reaches BRICKIE_SANDBOX_INIT_CONTAINERS"
else
  echo "  ✗ rendered: [brickie] sandbox.initContainers env mismatch: $rendered"; fails=$((fails + 1))
fi
assert_reject brickie "sandbox.egress not in enum"        --set hatchet.token=x --set sandbox.egress=all
assert_reject brickie "unknown key"                       --set hatchet.token=x --set networkPolicy.enabled=true

echo
if [ "$fails" -ne 0 ]; then
  echo "$fails schema assertion(s) failed."
  exit 1
fi
echo "All schema assertions passed."
