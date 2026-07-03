# AGENTS.md

Agent entry for the enhancement repository example. This repository is for
intent and acceptance, not implementation.

## Required Reading

Before creating or editing an enhancement, read:

1. [README.md](README.md)
2. [docs/enhancements/README.md](docs/enhancements/README.md)
3. [.gitcode/ISSUE_TEMPLATE/enhancement.md](.gitcode/ISSUE_TEMPLATE/enhancement.md)
4. [docs/releases/README.md](docs/releases/README.md) when release scope is
   affected
5. [examples/](examples/) only when working on a scenario-shaped example

## Agent Rules

- Do not design module internals here. Link to coding repository PRs and
  implementation evidence for implementation details.
- Do not duplicate class, interface, or dependency graphs from source. The main
  repository owns generated structure evidence.
- Treat every enhancement as an issue-first feature record. Keep it tied to a
  concrete problem, feature, owner review route, wave plan, and release intent.
- Keep the template generic; put scenario-shaped material under `examples/`.
- Name responsible humans for product, architecture or SIG review, test
  acceptance, and release ownership when those areas are affected.
- If the enhancement requires a public SPI/API change, dependency policy
  change, cross-module semantic change, or release behavior change, say so
  explicitly so the main repository PR can pick the right review route.

## Done Means

- problem, goal, non-goals, affected repositories, and owner route are clear;
- status labels, owner review, wave plan, and version scheduling fields are filled or
  explicitly marked not applicable;
- acceptance scenarios and evidence expectations are testable;
- linked coding repository PRs exist when implementation is active;
- release notes and operations expectations are resolved when release scoped.
