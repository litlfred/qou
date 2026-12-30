---
# qou-ub6z
$schema: bean/1.0.0
title: "Scope 0 < qT < 1 to Item 2 of split_tate_and_colour_curve_disjoint_from_negative_rational_j so Items 1 and 3 are non-vacuous over Z"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - lean-equivalence
  - eightfold-way
targets:
  - "prop:split-tate-colour-curve-negative-j-disjointness"
created_at: 2026-12-30T01:26:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect (surfaced during S2 Wave-5 cold `proof-narrative-lean-equiv` review, 2026-12-30)

- In `folio/quantum-observable-universe/eightfold-way/split-tate-colour-curve-negative-j-disjointness.md` (`prop:split-tate-colour-curve-negative-j-disjointness`), the preamble quantifies over any strict linearly ordered commutative ring $R$ with $N_\Sigma < 0 < D_\Sigma$, while `0 < q_T < 1` is scoped solely to Item 2 (truncated Tate products). Items 1 (Weierstrass models over $R$ with $\Delta > 0$) and 3 (the colour spectral curve $P_4(s), N_{12}(s)$ for $s \in R$) hold over discrete strict linearly ordered commutative rings such as $R = \mathbb{Z}$.
- In `QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.split_tate_and_colour_curve_disjoint_from_negative_rational_j` (`folio/quantum-observable-universe/lean/QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean:275-286`), `(hqT_pos : 0 < qT) (hqT_lt1 : qT < 1)` is placed as a top-level binder outside all three conjuncts, making the bundled theorem vacuously uninstantiable on $R = \mathbb{Z}$ (where no $q_T \in \mathbb{Z}$ satisfies $0 < q_T < 1$).

## Done when
- [x] `split_tate_and_colour_curve_disjoint_from_negative_rational_j` moves `∀ (qT : R), 0 < qT → qT < 1 → ∀ (M : Nat), ...` inside its second conjunct (and `∀ s : R` inside its third conjunct, checking any callers in the same file).
- [x] Cold independent 4-key `proof-narrative-lean-equiv` attestation passes on `prop:split-tate-colour-curve-negative-j-disjointness`.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21719` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21719`](https://github.com/litlfred/qou/pull/21719)** (`Closes #21718`, branch `claude/ub5w-ub6z-scope-and-bundle-lean-2026-12-30` @ `3eb6c171c6d86ad3636768c823278b744e817dcc` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21719` (`98ede44d141`, `a08d64528cd`, `43064d971cf`, owner card `A1` `2026-12-30 ~11:28Z`): scoped `0 < qT < 1` solely to Item 2 of `split_tate_and_colour_curve_disjoint_from_negative_rational_j` (`prop:split-tate-colour-curve-negative-j-disjointness`) so Items 1 and 3 are non-vacuous over `Z`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
