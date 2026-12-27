---
$schema: folio-memory/v1
id: an-unused-hypothesis-is-a-correctness-defect-not-a-lint-nit
label: trap
summary: "an UNUSED hypothesis is a correctness defect, not a lint nit"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Three files in one sweep carried an instance or hypothesis binder their proof
never consumed. The linter calls it "unused variable"; what it actually does is
**overstate the dependency** — an unconditionally true fact reads as conditional
on whatever the binder names. `dominant_subbraid_consistency` had
`[hd : DominantSubBraidAtEps6]` on a closure fact independent of it;
`sigma1_v21_param_sq_trace` had `hq : q ≠ 0` on a polynomial identity.

This is the mirror of the §3b-cond violations (a conditional result stated
unconditionally), and **neither direction is visible to `#print axioms`** —
both proofs are clean. Only reading the signature against the statement catches
either.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
