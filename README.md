# AI Enhancement Team Template

This is the reference **enhancement repository** layout. Use it when feature
intent, roadmap decisions, cross-project requirements, owner review, wave
planning, or release scheduling should live outside the main code repository.

Target GitCode repository:
[gitcode.com/Euphoria_Yan/AI_Enhancement_Team_Template](https://gitcode.com/Euphoria_Yan/AI_Enhancement_Team_Template)

The enhancement repository answers:

- why the feature exists;
- which scenario and user value it serves;
- which release or milestone wants it;
- which repositories and owners are affected;
- what acceptance evidence is expected before code is merged.

It does not own production code, module internals, or generated code graph
facts. Those stay in the coding repository.

## Repository Shape

```text
AI_Enhancement_Team_Template/
|-- README.md
|-- AGENTS.md
|-- docs/
|   |-- enhancements/
|   |   |-- README.md
|   |   `-- TEMPLATE.md
|   `-- releases/
|       `-- README.md
`-- examples/
    `-- README.md
```

## Collaboration With The Coding Repository

1. Create or update an enhancement proposal for new feature work.
2. Use owner review to accept or reject the proposal before implementation
   relies on it.
3. Record wave plan and target version or milestone.
4. Link the enhancement proposal from coding repository PRs.
5. Keep detailed implementation plans, module cards, code graph impact, tests,
   and migration evidence in the coding repository.
6. Mark the enhancement finished only after linked code PRs, release evidence,
   and owner sign-off are complete.

Bug fixes do not need an enhancement. They should be tracked by issues in the
coding repository.

Keep this template generic. Scenario-shaped enhancement examples belong under
[examples/](examples/).
