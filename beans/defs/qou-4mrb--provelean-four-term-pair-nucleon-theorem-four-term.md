---
# qou-4mrb
$schema: bean/1.0.0
title: 'PROVE(lean): four_term_pair_nucleon — theorem four_term_pair_nucleon [ctx : FourTermPairNucleonContext] : (∀ φ₀ φ₁ φ₀₁ : ℝ, ctx. [cited jones1987,manuscript]'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-sorry
    - paper-qou
    - infra-blocked
    - cite-jones1987
    - reorg-2026-10-04
created_at: 2026-08-01T23:31:07Z
updated_at: 2026-12-14T23:46:21Z
parent: qou-l2vh
---

**File:** `QOU/ParticleInteractions/four_term_pair_nucleon.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/ParticleInteractions/four_term_pair_nucleon.lean

### `four_term_pair_nucleon`  —  line 122  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `theorem four_term_pair_nucleon [ctx : FourTermPairNucleonContext] : (∀ φ₀ φ₁ φ₀₁ : ℝ, ctx.confinedNet φ₀ φ₁ φ₀₁ ctx.protonFlavours = protonNetTarget) ∧ (∀ φ₀ φ₁ φ₀₁ : ℝ, ctx.confinedNet φ₀ φ₁ φ₀₁ ctx.neutronFlavours = neutronNetTarget) `
- **Cited:** `[jones1987]`, `[manuscript]`
  - [jones1987] Jones (1987), *Hecke algebra representations of braid groups and link polynomials* — https://doi.org/10.2307/1971403
  - [manuscript] quantum-observable-universe/particle-interactions/four-term-pair-nucleon.md
- **Tractability:** Specific confinement net values ≈0.999/0.811 (proton/neutron); compute-backed numeric from the Hecke/GS engine, not a pure Lean theorem.
- **Next step:** Compute-backed numeric — the value lives in the Hecke/GS engine (witness JSON). Needs that compute formalized in Lean before the goal is provable; not a Mathlib gap.

## Round 82 Progress (PR #8389)
- Branch: `feat/round82-confdiff-gevreypos-hyproot-tracesq-normchain-43c1`
- Commit 1 (code + probe): `9fc5597f0f6558c185cf46ffd6acdc86ad1d4b21`
- Commit 2 (witness): `4a084d4105014f8457a64297f35613ebb0f95d6b` (`scriptSha256 = 0b271ed473fcb7e2f06260119e75930af659f57c2419e9542b05b4df69271355`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-14 — reconciled (completed) in the milestone-backlog drain (qou-sfms, batch A)
Evidence: folio/quantum-observable-universe/lean/QOU/Confinement/four_term_pair_nucleon.lean has 0 sorry. After the qou-uot9 restructure, four_term_pair_nucleon is derived from trace conjugation-invariance (trace_conj_of_mul_eq_one) and the Table 2/3 six-channel NF sums instead of projected from class fields, and canonicalFourTermPairNucleonContext shows the class is inhabited. The NF values themselves are recorded data (conjecture carrier), as the file's docstring says.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
