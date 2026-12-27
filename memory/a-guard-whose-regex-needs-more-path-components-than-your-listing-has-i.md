---
$schema: folio-memory/v1
id: a-guard-whose-regex-needs-more-path-components-than-your-listing-has-i
label: trap
summary: "a guard whose regex needs MORE path components than your listing has is VACUOUS"
createdAt: 2026-09-13
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Before extracting the cache I listed the archive truncated to **4** path
components and grepped it for `^content/[^/]+/lean/\.lake/packages` — which
needs **5**. It could never match; the "GUARD OK" it printed was about nothing,
and I nearly extracted 1.7 GiB over a live Mathlib source clone on the strength
of it. **Prefer a mechanical guard to a check you can fool yourself with:**
`tar xzvf - --exclude='content/*/lean/.lake/packages/*'` makes the property true
by construction regardless of what the archive holds, costs nothing, and `v`
into a file gives you the full manifest to audit afterwards (tar cannot list and
extract in one stream any other way). Same family as the `sed`-matching-nothing
false green in §19.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
