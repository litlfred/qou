---
# qou-atsd-t3
$schema: bean/1.0.0
title: 'T3: rank Sp(2m)=m — m=1 torus fully pinned (lower + torus-upper + self-centralizing over a field); remaining gap = MAXIMALITY via connected-reductive structure theory (root count)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-atomicity
created_at: 2026-07-26T00:55:56Z
updated_at: 2026-12-11T14:06:00Z
parent: qou-8lxd
---

DONE (#4285, AtomicityFromSelfDuality.lean, sorry-free) — the m=1 diagonal torus, fully pinned:
- diagEmbedHom + diagEmbedHom_injective: faithful Gm diagonal torus (rank SL2 >= 1, LOWER).
- sl2_diagonal_eq_diagEmbed: a diagonal SL2 matrix IS diag(t,t^-1) => diagonal torus = Gm
  EXACTLY (torus-level UPPER bound; this torus cannot be larger).
- commute_diagMat_imp_diagonal (over a Field): a matrix commuting with a REGULAR
  diag(t,t^-1) (t^2 != 1) is diagonal => the diagonal Gm is SELF-CENTRALIZING (the
  standard maximal-torus criterion). The t^2!=1 hyp records that maximality needs a
  unit of order >2 (true for R/C substrate, false over F2/F3).

OPEN (the genuine wall): concluding rank G <= 1 from self-centralizing needs the
CONNECTED-REDUCTIVE structure theory (self-centralizing torus in connected reductive
= maximal; all maximal tori conjugate; rank = its dimension). This is the root-count /
algebraic-group structure theory Mathlib lacks — the multi-session build. Also: general
m (Sp(2m), rank m); the ≃*-onto-range upgrade.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-26 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress (2026-11-16, PR #8203)
- [x] Formalized `symplecticShortRootCount`, `symplecticLongRootCount`, `symplecticTotalRootCount`, `symplecticLieDim`, and `symplectic_root_and_dimension_identities` in `folio/quantum-observable-universe/lean/QOU/Eightfold/RootOfUnityCutoffIsotopeHyperfineBetaCoulombAndSymplecticRoots.lean` + 50-dps mpmath witness (`qou_atsd_t3_symplectic_root_and_dimension_identities`) in PR #8203 (`74a091a53fd300f6f906db42c72c6a5e3e84e7b3`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — T3 bypassed on the Lie route (PR #11307, head d8f9dd8)
`QOU/Confinement/AtomicityLieChain.lean` (sorry-free, standard axioms):
- `rank_eq_of_lieEquiv`: Lie rank is invariant under Lie equivalence (infinite field).
- `rank_le_one_of_le_sl`: every Lie subalgebra of sl(Fin1⊕Fin1) has rank ≤ 1 (transport to sl(Fin 2) + `sl2_subalgebra_rank_le_one`).
- `jetTowerChain_of_selfDual`: jet-tower chain conditional only on `SelfDualToSymplectic` (T6) and `RankGroupEqRankLie` (T4). No `rank Sp(2m)=m` hypothesis.
General-m `rank Sp(2m)=m` is no longer on the atomicity critical path. Close on merge.

## 2026-12-07 — closed on merge (thread "Derive the Standard Model scope", qou-0uga triage)

PR #11307 merged 2026-12-05; `QOU/Confinement/AtomicityLieChain.lean` on main, 0 sorry. The entry above says "Close on merge": T3 is bypassed on the Lie route, general-m rank Sp(2m)=m is off the critical path. Remaining inputs are T4 (`qou-atsd-t4`) and T6 (`qou-atsd-t6-premise-triage`).

## 2026-12-11 — completed
Landed with PR #11307 (merged 2026-12-05).
