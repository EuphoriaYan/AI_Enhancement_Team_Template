# AGENTS.md

Agent entry for the internal enhancement repository example. This repository is
for confidential intent and acceptance, not implementation.

## Required Reading

Before creating or editing an enhancement, read:

1. [README.md](README.md)
2. [docs/enhancements/README.md](docs/enhancements/README.md)
3. [docs/status-labels.md](docs/status-labels.md)
4. [docs/review-rules.md](docs/review-rules.md)
5. [docs/handoff-url-rules.md](docs/handoff-url-rules.md)
6. [.gitcode/ISSUE_TEMPLATE/enhancement.md](.gitcode/ISSUE_TEMPLATE/enhancement.md)
   or [.github/ISSUE_TEMPLATE/enhancement.yml](.github/ISSUE_TEMPLATE/enhancement.yml)
7. [rfcs/TEMPLATE.md](rfcs/TEMPLATE.md) when creating a sanitized
   coding-repository handoff URL
8. [docs/releases/README.md](docs/releases/README.md) when release scope is
   affected
9. [examples/](examples/) only when working on a scenario-shaped example

## Agent Rules

- Do not design module internals here. Link to coding repository PRs and
  implementation evidence for implementation details.
- Do not duplicate class, interface, or dependency graphs from source. The main
  repository owns generated structure evidence.
- Use this repository for confidential enterprise requirements. Public feature
  requests should start in the coding repository issue tracker or SDD workflow.
- Treat every internal enhancement as an issue-first feature record. Keep it
  tied to a concrete problem, feature, owner review route, wave plan, and
  release intent.
- Treat issue labels as the status source of truth. Do not invent a separate
  status document.
- Write only sanitized handoff requirements under `rfcs/`. Do not copy
  confidential customer notes, private drafts, or internal raw demand records
  into coding-visible files.
- Coding repositories should cite or consume the handoff RFC only where
  visibility allows it. Public coding repositories need public-safe summaries,
  while internal trace links stay in approved private channels.
- Keep the template generic; put scenario-shaped material under `examples/`.
- Name responsible humans for maintainer triage, Technical Committee decision,
  affected owners, test acceptance, and release ownership when those areas are
  affected.
- If the enhancement requires a public SPI/API change, dependency policy
  change, cross-module semantic change, or release behavior change, say so
  explicitly so the main repository PR can pick the right review route.

## Done Means

- problem, goal, non-goals, affected repositories, and owner route are clear;
- status labels, owner review, wave plan, and version scheduling fields are
  filled or explicitly marked not applicable;
- acceptance scenarios and evidence expectations are testable;
- a sanitized handoff URL or public-safe summary exists when coding repository
  work needs stable feature context;
- linked coding repository PRs exist when implementation is active;
- release notes and operations expectations are resolved when release scoped.
