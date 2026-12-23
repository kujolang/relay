#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KUJO="${KUJO:-${KUJO_BIN:-$ROOT/../kujo/target/release/kujo}}"
version="$(tr -d '\r\n' < "$ROOT/VERSION")"
[[ "$version" =~ ^1\.[0-9]+\.[0-9]+$ ]]
grep -Fqx "version = \"$version\"" "$ROOT/kujo.toml"
grep -Fqx "version = \"$version\"" "$ROOT/kennel.toml"
grep -Fq "export RELAY_VERSION := \"$version\"" "$ROOT/src/contracts.kujo"
grep -Fq 'export MISSION_SPEC_VERSION := "1.0.0"' "$ROOT/src/contracts.kujo"
grep -Fq "[![Version](https://img.shields.io/badge/version-$version-black)]" "$ROOT/README.md"
grep -Fq "## [$version]" "$ROOT/CHANGELOG.md"
test "$(tr -d '\r\n' < "$ROOT/RUNTIME_VERSION")" = "$(jq -r '.dependencies.kujo.revision' "$ROOT/release/dependencies.json")"
jq -e --arg version "$version" '.relay_version == $version and (.dependencies | type == "object") and (all(.dependencies[]; (.revision | test("^[0-9a-f]{40}$")) and (.required | type == "boolean")))' "$ROOT/release/dependencies.json" >/dev/null
jq -e --arg version "$version" '.relay_product == $version and .mission_current == "1.0.0" and .mission_supported == ["1.0.0", "0.1.0"]' "$ROOT/release/contracts.json" >/dev/null

for mission in "$ROOT"/examples/*-mission.json; do
  test "$(jq -r '.version' "$mission")" = "1.0.0"
done

if [[ -x "$KUJO" ]]; then
  test "$(KUJO_BIN="$KUJO" "$ROOT/bin/relay" --version)" = "relay $version"
fi

grep -Fqx 'minimum_version = "1.0.0"' "$ROOT/kennel.toml"
grep -Fqx 'entry = "main.kujo"' "$ROOT/kennel.toml"
grep -Fqx 'stage = "production"' "$ROOT/kennel.toml"
grep -Fqx 'stability = "stable"' "$ROOT/kennel.toml"
grep -Fqx 'public_api = true' "$ROOT/kennel.toml"


# Exercise only failing preconditions in an empty environment.
for revision in '' incorrect; do
  if diagnostic=$(env -i PATH="$PATH" KUJO_BIN="$(command -v bash)" RELAY_LIVE_PROVIDER_APPROVED=true \
    RELAY_OFFLINE_FIXTURE=false RELAY_WATCHDOG_VERIFY=true RELAY_LIVE_MODEL=private-model \
    RELAY_LIVE_PROVIDER=openai-compatible RELAY_WATCHDOG_URL="${revision:+private-route}" \
    RELAY_WATCHDOG_DEPLOYED_REVISION="$revision" \
    bash "$ROOT/scripts/live_provider_verification.sh" "$ROOT/.never-created" 2>&1); then
    exit 1
  fi
  [[ "$diagnostic" != *private-* ]]
  if [[ -z "$revision" ]]; then
    [[ "$diagnostic" == *RELAY_WATCHDOG_URL* && "$diagnostic" == *RELAY_WATCHDOG_DEPLOYED_REVISION* ]]
  else
    [[ "$diagnostic" == *'deployed Watchdog revision differs'* ]]
  fi
done
echo "PASS Relay release metadata consistency and live preconditions"
