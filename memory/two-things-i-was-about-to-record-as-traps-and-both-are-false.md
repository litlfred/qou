---
$schema: folio-memory/v1
id: two-things-i-was-about-to-record-as-traps-and-both-are-false
label: stable
summary: "two things I was about to record as traps, and both are FALSE"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Recording these because the near-miss is the point (cf. the `ring_nf` retraction
at the end of this file). Before the run I had convinced myself that:

- **`linarith` cannot prove a `≠` goal.** It can. `have hne : x ≠ 1 := by
  linarith` from `h1 : x < 1` produced `hne : x ≠ 1` in the very error context
  that reported the *other* failures — the proof state is the evidence.
- **`positivity` cannot prove `0 < x^2/(1-x)`** because `1 - x` is not
  syntactically positive. It can, with `hpos : 0 < 1 - x` in context; `htail`
  likewise appears in the failing context, established.

Both "fixes" I wrote (`ne_of_lt h1`, `div_pos (pow_pos h0 2) hpos`) are fine and
more explicit, but neither was necessary. **The error log names every failure it
found; a tactic that does not appear in it succeeded.** Read the whole log
before theorising about a tactic — the failing hypotheses printed *above* the
error are a free proof that everything producing them worked.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
