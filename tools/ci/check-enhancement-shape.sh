#!/usr/bin/env bash
set -euo pipefail

gitcode_template='.gitcode/ISSUE_TEMPLATE/enhancement.md'
github_template='.github/ISSUE_TEMPLATE/enhancement.yml'
rfc_template='rfcs/TEMPLATE.md'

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

required_files=(
  "$gitcode_template"
  "$github_template"
  "$rfc_template"
  'docs/status-labels.md'
  'docs/review-rules.md'
  'docs/handoff-url-rules.md'
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Required enhancement file is missing: $file"
    status=1
  fi
done

if [[ "$status" -ne 0 ]]; then
  exit 1
fi

for pattern in "${required_patterns[@]}"; do
  if ! grep -Eq "$pattern" "$gitcode_template"; then
    echo "Enhancement issue template check failed: $gitcode_template is missing pattern: $pattern"
    status=1
  fi
done

github_required_patterns=(
  '^name: Internal Enhancement$'
  'status/draft'
  'Technical Committee'
  'handoff RFC URL'
  'Handoff And Privacy Check'
)

for pattern in "${github_required_patterns[@]}"; do
  if ! grep -Eq "$pattern" "$github_template"; then
    echo "GitHub issue template check failed: $github_template is missing pattern: $pattern"
    status=1
  fi
done

rfc_required_patterns=(
  '^# REQ-YYYY-NNN:'
  '^## Public Summary$'
  '^## Problem$'
  '^## Goals$'
  '^## Non-goals$'
  '^## Scope$'
  '^## Wave Plan$'
  '^## Acceptance Expectations$'
  '^## SDD Handoff$'
  '^## Handoff And Privacy Check$'
)

for pattern in "${rfc_required_patterns[@]}"; do
  if ! grep -Eq "$pattern" "$rfc_template"; then
    echo "RFC template check failed: $rfc_template is missing pattern: $pattern"
    status=1
  fi
done

exit "$status"
