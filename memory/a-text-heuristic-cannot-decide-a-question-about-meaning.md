---
$schema: folio-memory/v1
id: a-text-heuristic-cannot-decide-a-question-about-meaning
label: trap
summary: "a text heuristic cannot decide a question about MEANING"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Measured 2026-09-04, three detectors read candidate-by-candidate: commit
subjects for "is this done?" **2/12**; bean titles for "duplicates?" **bad both
ways** (it missed the pair it was built for); Lean docstrings for "does the body
compute what the doc claims?" **1/8**. All three were first estimated 3-6x too
optimistic **by their author**, always by reading subjects instead of bodies.

Every FP class is SEMANTIC — a quoted or negated verb on a REOPENING, a
deliberately parked bean, a title template, a doc stating an INTERMEDIATE value.
No regex reaches them.

**Choose what to OPEN with such a tool; never conclude. Read every candidate
before quoting a rate. Never ship a detector whose false positives are CORRECT
artifacts** — sharper than the rate. What works: ask WHEN not what; test the
ANSWER not the source; ask `git log -L`. Tables and all FP classes:
[`detector-precision-measured.md`](detector-precision-measured.md).

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/memory-traps.md` (owner card "Traps and stable facts only")._
