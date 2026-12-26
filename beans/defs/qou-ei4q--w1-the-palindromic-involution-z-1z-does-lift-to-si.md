---
# qou-ei4q
$schema: bean/1.0.0
title: 'W1: the palindromic involution z -> 1/z DOES lift to Sigma, and it is the elliptic involution'
status: todo
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-09-08T04:35:46Z
updated_at: 2026-12-22T09:46:49Z
parent: qou-frzo
---

## Result (2026-09-08) — POSITIVE, then a wider prune

**The involution lifts.** `z^3 * P(X/z, 1/z) = P(X, z)` for every `z != 0`, so
`iota~ : (X,z) |-> (X/z, 1/z)` carries Sigma to Sigma. It is an involution, and it
is the **first nontrivial automorphism of Sigma the corpus records**. Lean
`QOU.Mass.PalindromicInvolutionLift.colorCubic_inv_lift`, sorry-free.

Not new: the palindromy of `D` itself, used since 2026-05-19 at the coefficient
level (`w = z + 1/z` -> reciprocal cubic `16w^3+24w^2-13w+2`, three Galois
orbits). New: that it lifts to the CURVE.

**It is the elliptic involution.** 4 fixed points (all 3 over `z=1`, `X=0` over
`z=-1`, none over `0`/`infinity` which it swaps), both fibres unramified
(`D(1)=200`, `D(-1)=4`). Sigma has genus 1 (#7114), so Riemann-Hurwitz gives
`2*1-2 = 2(2g'-2) + 4`, `g' = 0`: `Sigma/iota~ ~ P^1`. And the corpus's own
`w = z + 1/z` IS that quotient coordinate on the base -- it has been computing on
the quotient for months without recording it.

**And the prune got WIDER than #6769.** Fixed points of a Moebius map solve a
quadratic, so three of them force the identity, so `Stab(B)` embeds in `S_6` and
every base automorphism preserving `B` has order <= 6 -- FINITE, for any
squarefree sextic. `q_0 > 1` has infinite order. So **no base automorphism of
`P^1` supplies the W1 q-shift**, not merely no dilation. This SUBSUMES #6769
rather than sitting beside it.

Explicit count (120 dps, labelled numerical, NOT exact): `Stab(B) = {id, iota} =
Z/2`, margin 119 orders of magnitude, realised permutations `id` and
`(0 1)(2 5)(3 4)` -- `iota` acting freely on the roots, as it must since
`D(+-1) != 0`.

**Scope.** (b) for "a base automorphism supplies the q-shift", with the invariants
cited. NOT excluded: a q-difference structure not arising from a base automorphism
at all; route 3 (RSZ/Sauloy), now supplied with a genus AND a distinguished
involution; anything from the monodromy representation. `D_q` is NOT constructed.

Prose-only, as in #6769/#7114: the covering-space step, and the finiteness of
`Stab(B)` (elementary, measured in T9a, but needs Moebius machinery Mathlib lacks).

Audit: `docs/audits/2026-09-08-w1-palindromic-involution-lifts-and-is-elliptic.md`.
Probe 32/32. Lean 16 decls, no `sorryAx`, verified from SOURCE (both dependencies
rebuilt first -- one olean predates its source by a month, the other did not exist).

Rides along: a fix to `scripts/lean-shadow-verify.sh`, which picked a 2-olean tree
over the restored 2442-olean one because a SessionStart `lake build` was filling
the paper package while it ran.

STAYS in-progress: W1 (`qou-d8de`) is open.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-08 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress (PR #8194)
- [x] Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/W1SpectralRigidityAndEllipticInvolution.lean` (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 advisory` across all 7 static vacuity/borrowed-name audits) and wired into `QOU.lean`.
- [x] Verified exact rational witness in `computations/probes/w1-spectral-rigidity-and-elliptic-involution.witness.json` (`scriptHash: 5e848ba624fe`, `scriptCommitSha: 62bd8cb179998d43808552b8955ff0b3857febae`, `allPassed: true`, `0` raw `float64` fields).
- [ ] Awaiting Merge Manager merge of PR #8194 (`b0ca85df1a1275572e6a829fccdff9eb4eff2fe0`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8194 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): this bean's object is not the Q_beta c_k ladder, so its scope is unchanged.
Grouped under theme R1 (C1 q-difference operator); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-19 — Stab(B) finiteness formalised (thread "Prove antipode axiom independence")
New `QOU/MassTheory/BranchStabiliserFiniteOrder.lean`, sorry-free, over any field: three fixed finite points force a scalar (`isScalar_of_three_fixed`); a Möbius map preserving a finite set with 3 finite points has finite order (`exists_pow_eq_id_of_mapsTo`); for q > 1, z ↦ qz preserves no such set (`no_finite_invariant_set_of_one_lt`). Uses Mathlib's GL(2,K) action on OnePoint K (6 Mathlib oleans built lean-direct). Commit a411e9fd85d on local branch claude/w1-branch-stabiliser-2026-12-19; push waits on the owner's branch card. Still prose only: the covering-space step and the "order ≤ 6" bound. Bean stays open: W1 (qou-d8de) is open.

## 2026-12-22 — parked (owner card R1, option A)
Research-scale (local q-difference classification at the ramified pole) with no consumer waiting. Restart: when a result needs the C1-to-spectral-curve bridge, or when the x = q^-2 probe (qou-qbe9x) shows the third site changes the slope inventory.

## 2026-12-26 — PR #19587 merged
BranchStabiliserFiniteOrder.lean (Stab(B) finiteness) is on main. Still prose only: the covering-space step and the order <= 6 bound. Parking (2026-12-22) unchanged.
