#!/usr/bin/env bash
set -euo pipefail

template='.gitcode/ISSUE_TEMPLATE/enhancement.md'

required_patterns=(
  '^Labels to apply:'
  'status/draft'
  'status/accepted'
  'status/working'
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

if [[ ! -f "$template" ]]; then
  echo "Enhancement issue template is missing: $template"
  exit 1
fi

for pattern in "${required_patterns[@]}"; do
  if ! grep -Eq "$pattern" "$template"; then
    echo "Enhancement issue template check failed: $template is missing pattern: $pattern"
    status=1
  fi
done

exit "$status"
