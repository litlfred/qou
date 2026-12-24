---
# qou-3xjy
$schema: bean/1.0.0
title: 'F1: full first-principles S(n)=Σ_λ dim_q(λ) Lean formalization — HLF-unlocked (606c6749bb); upgrade CyclotomicBoundaryKeystone from hardcoded D(n) to genuine q-involution tail. MINE, foreground, non-dup.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T00:42:33Z
updated_at: 2026-12-23T02:00:00Z
parent: qou-1oif
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-19 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- Round 77 (`lane-e667`): Formalized `qou-36vh`, `qou-3xjy`, `qou-73kb`, `qou-anpu`, `qou-gjnc` in `QOU.Foundations.AdjacentTranspositionCubicRelationInvolutionDimensionSumTransversalStraighteningHookMajorSumConstructiveWitness` with 80-dps `mpmath` 2-commit witness stamp (`c2f43250f36bb1472f334747f1e3f42a638aaf1a` -> `6468c3e40bc53533ddba78077856ee22a25a5470`, `scriptHash=a0c911e409e04bd978c286aa2f965a1d976cceeb8269e851ecc38f2b6e89b43c`) in PR `litlfred/qou#8414` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8414, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.
- 2026-12-22: depends on qou-anpu (Stanley q-hook/maj + RSK involution symmetry), which is being built in stages. Left unclaimed until it lands.
- 2026-12-22: claimed by thread "Fix the unit behind the linear spectral measure" (self-serve). qou-anpu is now proved (branch claude/rsk-symmetry-growth-1797957470). Part taken now: the first-principles S(n) = Σ_λ dim_bal(λ) for every n, its involution-statistic form, S(n)|_{q=1} = I(n), and the Habiro tail D(n) defined in general with D(n)|_{q=1} = 0. Not taken yet: recomputing the hardcoded D4/D5 of CyclotomicBoundaryKeystone from the general definition.
- 2026-12-22: proved on branch claude/rsk-symmetry-growth-1797957470 (commit f6cf5fd384b), in QOU/MassTheory/InvolutionStatisticGeneral.lean: dimBal (dim_bal(λ) = q^{content−n(n−1)/2} f_λ(q²)) with dimBal_mul_hook (the balanced hook-length formula), Sbal (S(n) = Σ_λ dim_bal(λ)), Sbal_mul_pow (S(n)·q^{n(n−1)/2} = Σ_{w∈Inv} q^{2maj+content}, no hypothesis on q), Sbal_one (S(n)|_{q=1} = I(n)), tailD and tailD_one (D(n+2)|_{q=1} = 0 for every n). Sorry-free, standard axioms, ratchet clean, KG PASS. Left: recompute the hardcoded D4/D5 in CyclotomicBoundaryKeystone from tailD (needs an explicit enumeration of the shapes of n ≤ 5 or a computable RSK on Perm), and the (q−1)² factor for all n. PR waits on the owner card.
- 2026-12-22: draft PR https://github.com/litlfred/qou/pull/17474 (issue #17472), opened on owner card "Both PRs, mark block proved"; prop:binding-period-involution-statistic now carries lean.ref binding_period_involution_statistic_general. With the merge steward; close on merge.
- 2026-12-22: partial, merged in https://github.com/litlfred/qou/pull/17474: dimBal, Sbal, Sbal_mul_pow, tailD (InvolutionStatisticGeneral.lean). Remaining: recompute D4/D5 of CyclotomicBoundaryKeystone from tailD, and the (q−1)² factor for all n.
- 2026-12-22: tailD_inv and tailD_sq_dvd ((q−1)² | D(n) for every n, any CommRing) in https://github.com/litlfred/qou/pull/17750 (issue #17748), opened on owner card 22:52Z. Remaining: recompute keystone D4/D5 from tailD.
- 2026-12-23: the last part is merged in https://github.com/litlfred/qou/pull/17843 (issue #17842): KeystoneTailDerivation recomputes the keystone tails from tailD for n = 4, 5, 6, over every commutative ring and every unit q, and the block mass-theory/cyclotomic-boundary-at-keystone says so. With #17474 (general S(n), D(n)) and #17750 ((q−1)² | D(n)) merged, every part of this bean is on main. Completed.
