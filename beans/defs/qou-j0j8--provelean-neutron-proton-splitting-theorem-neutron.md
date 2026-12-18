---
# qou-j0j8
$schema: bean/1.0.0
title: 'PROVE(lean): neutron_proton_splitting — theorem neutron_proton_splitting [ctx : NeutronProtonSplittingContext] : (ctx.m_n - ctx.m_ [cited faddeev1994,manuscript]'
status: scrapped
type: task
priority: normal
tags:
    - paper-qou
    - infra-blocked
    - cite-faddeev1994
    - reorg-2026-10-04
    - compute-accuracy
    - lean
    - cited-sorry
created_at: 2026-08-01T23:31:09Z
updated_at: 2026-12-14T23:46:21Z
parent: qou-qqyb
---

**File:** `QOU/Torsion/neutron_proton_splitting.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/Torsion/neutron_proton_splitting.lean

### `neutron_proton_splitting`  —  line 96  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `theorem neutron_proton_splitting [ctx : NeutronProtonSplittingContext] : (ctx.m_n - ctx.m_p = ctx.α * |ctx.Φ_udd - ctx.Φ_uud|) ∧ (|ctx.m_n - ctx.m_p - codataNeutronProtonSplittingMeV| ≤ 0.01 * codataNeutronProtonSplittingMeV) `
- **Cited:** `[manuscript]`, `[faddeev1994]`, `[manuscript]`
  - [manuscript] quantum-observable-universe/particle-interactions/neutron-proton-splitting.md
  - [faddeev1994] Faddeev, Kashaev (1994), *Current-like variables in massive and massless integrable models* — https://doi.org/10.1007/BF02101594
- **Tractability:** m_n−m_p = α·|Φ_udd−Φ_uud| within 1% of CODATA; compute-backed numeric (Faddeev current variables), not a pure Lean theorem.
- **Next step:** Compute-backed numeric — the value lives in the Hecke/GS engine (witness JSON). Needs that compute formalized in Lean before the goal is provable; not a Mathlib gap.

## Round 82 Progress (PR #8389)
- Branch: `feat/round82-confdiff-gevreypos-hyproot-tracesq-normchain-43c1`
- Commit 1 (code + probe): `9fc5597f0f6558c185cf46ffd6acdc86ad1d4b21`
- Commit 2 (witness): `4a084d4105014f8457a64297f35613ebb0f95d6b` (`scriptSha256 = 0b271ed473fcb7e2f06260119e75930af659f57c2419e9542b05b4df69271355`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-14 — reconciled (scrapped) in the milestone-backlog drain (qou-sfms, batch A)
Superseded by qou-octr (completed): the unconstrained context statement is proved FALSE in folio/quantum-observable-universe/lean/QOU/LiftingDescent/neutron_proton_splitting.lean (neutron_proton_splitting_unconstrained_false). The file now states the corpus-pinned form over NeutronProtonSplittingNumerics, sorry-free. No sorry remains to discharge.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
