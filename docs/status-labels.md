# Status Labels

Enhancement issue labels are the source of truth for feature status. Do not
create a separate status document or duplicate status in a standalone proposal.

Each enhancement issue should have exactly one `status/*` label.

## Labels

- `status/draft`: intent is being shaped. The issue may move to `accepted`,
  `rejected`, `closed`, or `superseded`.
- `status/accepted`: the Technical Committee accepted the problem, goal, rough
  scope, wave plan, and acceptance bar. Coding repository planning may begin.
- `status/working`: linked coding repository work is active for the current
  wave.
- `status/finished`: linked implementation, evidence, release notes, and owner
  sign-off are complete.
- `status/closed`: no further work is planned, without saying the idea was
  rejected.
- `status/rejected`: the draft issue was not accepted as written.
- `status/superseded`: another enhancement issue or release plan replaces this
  one.

## Allowed Transitions

```text
draft
  -> accepted
  -> rejected
  -> closed
  -> superseded

accepted
  -> working
  -> closed
  -> superseded

working
  -> finished
  -> closed
  -> superseded

finished
  -> closed
```

Use `closed` or `superseded` for accepted or working issues that stop being
valid. Do not move an accepted or working issue back to `rejected`; rejection is
a draft-stage decision.

## Review Labels

- `review/maintainer`: maintainer triage or repository hygiene review is needed.
- `review/technical-committee`: Technical Committee decision is needed.
- `review/test`: test acceptance review is needed.
- `review/release`: release or operations review is needed.

Review labels show pending attention. They are not status labels.
