# Enhancements

Enhancements are issue-first feature records for confidential enterprise
requirements: lightweight, reviewable issues for work that needs private
alignment before or alongside code changes.

Public feature requests do not need this repository. File them directly in the
coding repository as issues or SDD feature requests.

Use an enhancement when the work involves one or more of:

- enterprise customer demand that cannot be public;
- private roadmap or release commitment;
- a confidential product or user-facing feature;
- cross-repository coordination;
- cross-module semantics;
- public SPI/API or compatibility policy;
- release intent, rollout, operations, or support ownership;
- dependency, license, security, or compliance decisions;
- a multi-wave effort that cannot be understood from one code PR alone.

Do not use an enhancement for small module-local bug fixes that can be fully
reviewed in the main repository PR.

When an enhancement issue exists, it should absorb content that would otherwise
make coding repository PRs heavy: product problem, scenario value, roadmap
intent, release expectations, cross-repository coordination, ownership route,
and acceptance bar. Coding repository PRs should stay focused on implementation
evidence.

## Status Labels

Use labels as the source of truth for state. Do not duplicate a separate status
field in a standalone planning document. See
[status-labels.md](../status-labels.md) for the allowed labels and state
transitions.

In short:

- `status/draft` is shaping and review.
- `status/accepted` means the Technical Committee has accepted intent, rough
  scope, wave plan, and acceptance bar.
- `status/working` means linked coding repository work is active.
- `status/finished` means implementation, evidence, release notes, and owner
  sign-off are complete.
- `status/rejected`, `status/closed`, and `status/superseded` are terminal or
  replacement outcomes.

## Main Repository Linkage

Every implementation PR that depends on an internal enhancement should carry a
public-safe summary. It may link the handoff RFC or enhancement issue only where
the coding repository visibility allows it. The main repository still owns:

- module cards;
- code graph or source impact evidence;
- tests, CI, and release verification;
- migration and rollback mechanics.

See [handoff-url-rules.md](../handoff-url-rules.md) for URL and privacy rules.

## Required Planning

Before a coding repository begins feature implementation, the enhancement issue should
name:

- public or private source boundary;
- owner review route;
- affected repositories and modules;
- target version or milestone, or why scheduling is not applicable;
- wave plan from baseline through hardening;
- acceptance evidence expected from coding and test repositories.

## Issue Template

Use the platform issue template as the required shape for enhancement issues:

- GitCode: [.gitcode/ISSUE_TEMPLATE/enhancement.md](../../.gitcode/ISSUE_TEMPLATE/enhancement.md)
- GitHub: [.github/ISSUE_TEMPLATE/enhancement.yml](../../.github/ISSUE_TEMPLATE/enhancement.yml)

Discussion, owner review, and status changes should happen on the issue thread
through comments and labels.

## Handoff RFCs

Use [rfcs/TEMPLATE.md](../../rfcs/TEMPLATE.md) when the accepted enhancement
needs a stable coding handoff artifact. The RFC is a sanitized handoff from the
internal enhancement repository to coding repositories; it is not an
implementation plan and it is not the universal public requirement source.
