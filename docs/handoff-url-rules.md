# Handoff URL Rules

Internal enhancement repositories should produce stable sanitized handoff URLs
for coding repositories when confidential enterprise requirements cannot start
as public coding repository issues.

Coding repositories should not depend on local paths, private drafts, raw
customer notes, or chat transcripts.

## Handoff RFC Path

Sanitized handoff requirements live under:

```text
rfcs/REQ-YYYY-NNN.md
```

Examples:

- `rfcs/REQ-2026-015.md`
- `rfcs/REQ-2026-016.md`

Requirement IDs are permanent. Do not reuse a retired or superseded ID.

## URL Rules

- Use a web URL to a merged handoff RFC on the enhancement repository default
  branch when the coding repository is allowed to see it.
- Use an immutable commit URL when the coding repository must prove the exact
  requirement snapshot used for a release candidate.
- Do not use branch draft URLs as the final implementation reference.
- Do not use local submodule paths as the only reference. A submodule may make
  handoff requirements locally available, but the coding PR should still cite an
  approved handoff URL or public-safe summary.
- Do not require public coding repositories to link confidential internal demand
  records.

## Privacy Boundary

The handoff RFC is a sanitized artifact. It may summarize a private internal
requirement, but it must not include:

- customer secrets;
- unapproved business terms;
- private incident details;
- raw meeting notes;
- internal-only architecture or security material.

If the coding repository is private and the organization allows it, the PR may
link the handoff RFC and the enhancement issue for review history.

If the coding repository is public, the PR should include a public-safe summary
and keep internal trace links in approved private channels.

## Submodule Use

A private coding repository may include the internal handoff repository as a Git
submodule for local access:

```text
project-alpha/
|-- src/
`-- requirements/
    `-- rfcs/
        `-- REQ-2026-015.md
```

Public coding repositories should not include this internal repository as a
submodule. AI tools that only access a public coding repository should only see
public-safe summaries.
