---
# qou-mlun
title: 'GAP: mass = |tr_M| needs Frobenius-Hopf structure on H_n/rad'
status: todo
type: task
priority: high
created_at: 2026-12-04T07:53:54Z
updated_at: 2026-12-04T18:30:00Z
---

Pairing degenerate under D (exists_nonzero_wtrace_orthogonal); int_A = eps assumed never built; equality with |tr_M| unformalised; 'modulus = bar-even' sentence false (owner excision 2026-11-15), needs consent. Report C.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (commit 26bf9820a, PR #11213): steps 1-2 (quotient, nondegenerate trace) were already proved (MarkovTraceQuotient.lean, TraceQuotGeneric.lean). New BraidKnotOctonion/MarkovQuotientCounit.lean: wtrace_not_multiplicative; no_algHom_eq_quotTrace = Negative (b): trace on H_n/rad never a bialgebra counit (n>=2). singleLevelMass = Reading (definition). Proposed, not made: drop 'assume ∫_A = ε' from the block; consider demoting to definition. OPEN: rho(beta) onto Hecke carrier; H_n/rad ≅ TL_n by relations; any derivation of mass = trace.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Not closable yet: 26bf9820a (MarkovQuotientCounit.lean) and 2e081f757 are on PR #11213, still OPEN with conflicts. The 'modulus = bar-even' excision needs the owner's consent (card posted in the thread).
