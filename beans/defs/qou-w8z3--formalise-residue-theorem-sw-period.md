---
# qou-w8z3
$schema: bean/1.0.0
title: 'Formalise in Lean the bounding-cycle residue theorem used by prop:sw-period-residue-sum (cited forster1981 Thm 10.21)'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T19:10:00Z
updated_at: 2026-12-22T21:54:39Z
---

Result-completeness drain vol3, 2026-12-11. prop:sw-period-residue-sum is provedIn forster1981 Thm. 10.21 (residue theorem). The Lean declaration period_eq_zero_of_total_residue_vanishes takes the period-residue identity as a structure field. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean statement, from Mathlib's Cauchy integral / circle integral API, that the integral of a meromorphic form over the boundary of a region containing finitely many poles equals 2πi times the sum of the enclosed residues (at least for circles and a finite pole set), applied in place of the structure field.

Also (prose-only steps of prf:sw-period-residue-sum):
- *Bar-symmetry*: D(z,1) = −(16z⁶+24z⁵+35z⁴+50z³+35z²+24z+16) is palindromic, z⁶D(1/z,1) = D(z,1), and −z⁻³D(z,1) = C(z+z⁻¹) with C(w) = 16w³+24w²−13w+2 (polynomial identities, ring-first); disc C = −80000, C(−2) = −4, C(−1) = 23, C(2) = 200; hence one pair of branch points on |z| = 1 and two reciprocal pairs off it.
- *Six poles*: D(z,1) is squarefree (six distinct roots), from the reduction to C and C(±2) ≠ 0.
- *Classical-jet vanishing*: the residue of an exact meromorphic form dg is zero at every pole (termwise derivative of a Laurent series has no t⁻¹ term).

Scope widened 2026-12-11 (vol3 fix round 2, after independent review rr-vol3 note 3): this bean covers the cited theorem AND the steps argued only in prose in the proof block, which have no Lean either.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

Circle case circleIntegral_principal_parts (new prop:sw-period-residue-sum-circle) and the branch-locus algebra (QOU/Core/SWBranchLocus.lean). Open: general bounding cycle; 2+4 position of the branch points relative to |z| = 1.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).


## 2026-12-15 — scrapped (owner card, round 3 slice 01, tapped "B. Scrap 5 cited, keep 8 gaps")
The result block already cites its proof from the literature. Under the three-status rule (proved, conjecture with beans, or citation), the citation is a complete status, so a Lean formalisation is optional. Nothing is deleted, and the block and its citation stay as they are. Reopen this bean if a Lean version is wanted later.

## Note 2026-12-18 (qou PR #15482)

Bean stays scrapped per the 2026-12-15 owner card. Optional Lean already written: the 2+4 position of the SW branch points (SWBranchPosition.lean, cubic_root_unique, branch_points_on_unit_circle) in PR #15482; the residue theorem itself is not formalised.

## Reopened 2026-12-22 (thread "Prove cited information and knot results in Lean", lane R5-N7)

Scrapped on 2026-12-15 as optional; taken up again under the owner's request of 2026-12-22 for "lean proofs of citations, etc.". Claimed by this thread.
Scope: the residue theorem for a meromorphic function with finitely many poles and any piecewise C^1 closed curve in the plane that avoids them, with winding numbers, and that the residues on the projective line sum to zero.

2026-12-22: proved. `Complex.ResidueTheorem.residue_theorem` (any closed piecewise C^1 curve, finitely many poles, winding numbers), `sum_residues_eq_zero` (forms on the projective line) and `isResidue_deriv`, collected for the block in `QOU.Transcendental.Brings.SWPeriodResidueSum.sw_period_residue_sum`; standard axioms only. The proof block is the narrative form. Branch claude/project-thread-g0novz, head 71b8446de6. Waits for the owner's card.

2026-12-22 20:35Z: in PR #17613 (owner approved opening and merging on a card), with the merge steward at head fcadd703c7. All gates pass. Close on merge.

Merged in PR 17613 (2026-12-22 21:48Z).
