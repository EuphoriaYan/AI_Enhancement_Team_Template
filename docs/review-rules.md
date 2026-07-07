# Review Rules

The internal enhancement repository separates confidential demand shaping from
implementation. It does not replace human accountability.

## Technical Committee

The Technical Committee is the small decision body that accepts or rejects
confidential feature intent before coding repository work relies on it.

It owns decisions about:

- whether the feature should exist;
- whether the problem, goal, rough scope, privacy boundary, and wave plan are
  acceptable;
- whether the feature belongs in the target release or milestone;
- whether cross-repository, public contract, data ownership, security, license,
  or operations impact needs a stronger review route.

The Technical Committee should not review every implementation detail here.
Coding repositories own code-level design, source evidence, tests, and PR
approval.

## Maintainers

Maintainers keep the enhancement repository usable. They triage issues, check
template completeness, apply labels, route reviewers, and make sure handoff RFCs
are sanitized and linkable only where visibility allows it.

Maintainer triage does not equal feature acceptance unless the Technical
Committee has explicitly delegated that decision for a narrow class of work.

## Affected Owners

Affected owners and maintainers confirm that the enhancement names the right
repositories, modules, interfaces, release obligations, and evidence expected
from coding repositories.

Owner approval in this repository is a planning signal. Final code acceptance
still happens in the coding repository PR.

## SIG Or Working Group

A SIG or working group may discuss the enhancement, provide feasibility input,
and help execute waves. Do not use SIG membership as a substitute for Technical
Committee acceptance.

## Test, Release, And Operations Review

Use test, release, and operations reviewers when the enhancement changes:

- scenario acceptance expectations;
- release notes, migration, or rollback;
- deployment, monitoring, incident response, or support ownership;
- dependency, license, security, or compliance posture.
