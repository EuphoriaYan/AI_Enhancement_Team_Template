# Enhancements

Enhancements are feature proposals: lightweight, reviewable records for work
that needs alignment before or alongside code changes.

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

When an enhancement exists, it should absorb content that would otherwise make
main-repository proposals heavy: product problem, scenario value, roadmap
intent, release expectations, cross-repository coordination, ownership route,
and acceptance bar. Coding repository PRs should stay focused on implementation
evidence.

## Status

- `draft`: intent is being shaped.
- `accepted`: responsible reviewers accept the feature intent, owner route,
  rough scope, wave plan, and acceptance bar.
- `implementing`: linked main repository work is active.
- `finished`: linked implementation, evidence, release notes, and ownership are
  complete.
- `closed`: no further work is planned without implying rejection.
- `rejected`: the proposal is not accepted as written.
- `superseded`: replaced by another enhancement or release plan.

## Main Repository Linkage

Every implementation PR that depends on an enhancement should link it in the PR
description. The main repository still owns:

- module cards;
- code graph or source impact evidence;
- tests, CI, and release verification;
- migration and rollback mechanics.

## Required Planning

Before a coding repository begins feature implementation, the enhancement should
name:

- owner review route;
- affected repositories and modules;
- target version or milestone, or why scheduling is not applicable;
- wave plan from baseline through hardening;
- acceptance evidence expected from coding and test repositories.
