# Enhancements

Enhancements are issue-first feature records: lightweight, reviewable issues for
work that needs alignment before or alongside code changes.

Use an enhancement when the work involves one or more of:

- a product or user-facing feature;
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

- `status/draft`: intent is being shaped.
- `status/accepted`: responsible reviewers accept the feature intent, owner route,
  rough scope, wave plan, and acceptance bar.
- `status/working`: linked coding repository work is active for the current wave.
- `status/finished`: linked implementation, evidence, release notes, and ownership are
  complete.
- `status/closed`: no further work is planned without implying rejection.
- `status/rejected`: the issue is not accepted as written.
- `status/superseded`: replaced by another enhancement issue or release plan.

Use labels as the source of truth for state. Do not duplicate a separate status
field in a standalone planning document.

## Main Repository Linkage

Every implementation PR that depends on an enhancement should link its issue in the PR
description. The main repository still owns:

- module cards;
- code graph or source impact evidence;
- tests, CI, and release verification;
- migration and rollback mechanics.

## Required Planning

Before a coding repository begins feature implementation, the enhancement issue should
name:

- owner review route;
- affected repositories and modules;
- target version or milestone, or why scheduling is not applicable;
- wave plan from baseline through hardening;
- acceptance evidence expected from coding and test repositories.

## Issue Template

Use [.gitcode/ISSUE_TEMPLATE/enhancement.md](../../.gitcode/ISSUE_TEMPLATE/enhancement.md)
as the required shape for enhancement issues. Discussion, owner review, and
status changes should happen on the issue thread through comments and labels.
