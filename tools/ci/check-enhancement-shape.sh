#!/usr/bin/env bash
set -euo pipefail

required_patterns=(
  '^Status:'
  '^Enhancement owner:'
  '^## Problem$'
  '^## Goal$'
  '^## Non-goals$'
  '^## Affected Scope$'
  '^## Owner Review$'
  '^## Wave Plan$'
  '^## Version Scheduling$'
  '^## Scenario Acceptance$'
  '^## Boundary Expectations$'
  '^## Implementation Coordination$'
  '^## Release Notes Input$'
)

status=0

while IFS= read -r -d '' file; do
  for pattern in "${required_patterns[@]}"; do
    if ! grep -Eq "$pattern" "$file"; then
      echo "Enhancement shape check failed: $file is missing pattern: $pattern"
      status=1
    fi
  done
done < <(find . -path '*/docs/enhancements/*.md' ! -name README.md -print0)

exit "$status"
