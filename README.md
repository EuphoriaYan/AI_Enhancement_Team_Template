# AI Enhancement Team Template

This is the reference **internal enhancement repository** layout. Use it when
enterprise customer requirements, roadmap intent, cross-project decisions, owner
review, wave planning, or release scheduling cannot be handled in the public or
main code repository.

Do not use this repository as the universal place for every requirement. Public
feature requests can be filed directly in the coding repository as issues or
SDD feature requests. This repository is for confidential or access-controlled
requirements that need a private decision trail.

Target GitCode repository:
[gitcode.com/Euphoria_Yan/AI_Enhancement_Team_Template](https://gitcode.com/Euphoria_Yan/AI_Enhancement_Team_Template)

Target GitHub repository:
[github.com/EuphoriaYan/AI_Enhancement_Team_Template](https://github.com/EuphoriaYan/AI_Enhancement_Team_Template)

The internal enhancement repository answers:

- why the feature exists;
- which scenario and user value it serves;
- which release or milestone wants it;
- which repositories and owners are affected;
- what acceptance evidence is expected before code is merged;
- which sanitized handoff context may be shown to coding repositories and AI
  tools.

It does not own production code, module internals, or generated code graph
facts. Those stay in the coding repository.

## Repository Shape

```text
AI_Enhancement_Team_Template/
|-- README.md
|-- AGENTS.md
|-- .github/
|   |-- ISSUE_TEMPLATE/
|   |   `-- enhancement.yml
|   |-- PULL_REQUEST_TEMPLATE.md
|   `-- labels.yml
|-- .gitcode/
|   |-- ISSUE_TEMPLATE/
|   |   `-- enhancement.md
|   `-- PULL_REQUEST_TEMPLATE.md
|-- docs/
|   |-- enhancements/
|   |   `-- README.md
|   |-- handoff-url-rules.md
|   |-- review-rules.md
|   |-- status-labels.md
|   `-- releases/
|       `-- README.md
|-- rfcs/
|   |-- README.md
|   `-- TEMPLATE.md
`-- examples/
    `-- README.md
```

## Collaboration With The Coding Repository

Use this repository only for requirements that should not start as public
coding repository issues. For public requirements, open the issue directly in
the coding repository and follow that repository's SDD workflow.

1. Create or update an internal enhancement issue for confidential enterprise
   feature work.
2. Use maintainer triage, Technical Committee decision, and issue labels to
   accept or reject the issue before implementation relies on it.
3. Record wave plan, target version or milestone, and public/private boundary.
4. Create a sanitized handoff RFC under [rfcs/](rfcs/) when a coding repository
   or AI tool needs stable requirement context.
5. Link the handoff RFC URL only where the coding repository visibility allows
   it. For public coding repositories, provide a public-safe summary in the PR
   and keep internal links in approved private channels.
6. Keep detailed implementation plans, module cards, code graph impact, tests,
   and migration evidence in the coding repository.
7. Mark the enhancement issue finished only after linked code PRs, release
   evidence, and owner sign-off are complete.

Bug fixes do not need an enhancement. They should be tracked by issues in the
coding repository.

## Feature Flow

```text
public feature idea
  -> coding repository issue or SDD feature request
  -> coding repository plan, tasks, implementation, and PR evidence

confidential enterprise feature idea
  -> internal enhancement issue
  -> maintainer triage
  -> Technical Committee accepted/rejected decision
  -> sanitized handoff RFC under rfcs/REQ-YYYY-NNN.md when needed
  -> coding repository SDD plan, tasks, implementation, and PR evidence
  -> enhancement issue status/finished after release evidence is complete
```

Use the issue for private discussion, review, labels, and status. Use the
handoff RFC for the stable, sanitized context that coding repositories and AI
tools may cite or consume according to repository visibility.

See:

- [docs/enhancements/README.md](docs/enhancements/README.md) for the issue-first
  enhancement flow.
- [docs/status-labels.md](docs/status-labels.md) for label names and status
  transitions.
- [docs/review-rules.md](docs/review-rules.md) for Technical Committee,
  maintainer, and owner responsibilities.
- [docs/handoff-url-rules.md](docs/handoff-url-rules.md) for stable handoff URL
  and privacy rules.

Keep this template generic. Scenario-shaped enhancement examples belong under
[examples/](examples/).
