---
$schema: folio-memory/v1
id: a-ripgrep-file-cap-is-not-a-result-measured-on-myself-2026-08-30
label: trap
summary: "a ripgrep FILE CAP is not a result (measured on myself, 2026-08-30)"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
A scoped SEMF sweep returned `Found 60 files limit: 60`. That line is
**truncation**, not a count, and it was read as a count. The uncapped re-run
returned **98**. Worse, the background job launched as the uncapped check was
*itself* silently short — 62 hits, `content/` only, no `computations/` or
`docs/` at all, exit 0 — while `computations/.../delta2phi_semf_pairing_probe.py`
is literally named `semf`. So two independent measurements of one surface were
both incomplete, in different ways, and both exited clean.

**Read the cap line before the hit list, and when a second pass is meant to
confirm a first, verify its SCOPE covers the trees the first one did.** An
exit-0 grep over the wrong subtree is indistinguishable from an exhaustive one.

In that instance the verdict survived — the seven recovered files were all
pre-refutation and none bore on the question — but that was luck, not method.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/library-and-staleness-traps.md` (owner card "Traps and stable facts only")._
