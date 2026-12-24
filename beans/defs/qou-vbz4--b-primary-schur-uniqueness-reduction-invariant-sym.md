---
# qou-vbz4
$schema: bean/1.0.0
title: 'B (PRIMARY): Schur-uniqueness reduction — invariant symmetric forms on irreducible std unique up to scalar ⇒ Markov Gram ∝ Hodge Gram (Lean core + reduce to scale c + S₅-equivariance premise)'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T16:54:55Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-3l2l
---

## 2026-11-16 — Owner Ruling `Q-3L2L-1 = 1` Executed (`litlfred/qou#8141`)

- **Lean 4 formalization (`0` `sorry`, generic `{R : Type u}` per §7c):** `folio/quantum-observable-universe/lean/QOU/AlphaEM/StdBlockHoefsmitMarkovSchur.lean` (wired into `folio/quantum-observable-universe/lean/QOU.lean`, commit `593cd323f3c15de52fd2e46e8f2346c6fd815c68`, PR `https://github.com/litlfred/qou/pull/8141`), complementing the on-`main` `QOU/Archimedean/SchurInvariantFormProportional.lean`, `QOU/Archimedean/MatrixSchurCommutant.lean`, `QOU/Archimedean/MarkovGramRealSymm.lean`, and `QOU/Archimedean/InvariantFormTransport.lean`:
  - Formalizes `InvariantFormInSchurLine` over generic `R` on `SYT41 × SYT41` and proves `schur_invariantForm_proportional` ($B_1(u,v) = c \cdot B_2(u,v)$ with $c = \text{markov\_norm} \cdot \text{hodge\_norm}^{-1}$), uniqueness `schur_scalar_unique`, and invertibility `schur_scalar_unit` ($c \cdot c^{-1} = 1$, $c^{-1} \cdot c = 1$).
  - Proves the non-vacuity theorem `non_vacuity_unaligned_not_proportional`: without the $S_5$-equivariant intertwiner $U$, the raw isogeny-frame Hodge diagonal $(5, 5, 5, 1)$ is NOT entrywise proportional to the classical Hoefsmit diagonal $(576, 432, 384, 360)$ over $\mathbb{Z}$, establishing that the $S_5$-equivariance / intertwiner premise is load-bearing.
- **50-dps `mpmath` + exact rational/symbolic probe & witness:** `computations/alpha_em/std_block_hoefsmit_markov_schur_probe.py` and `computations/alpha_em/std-block-hoefsmit-markov-schur.witness.json` (9/9 assertions PASS), certifying 1-dimensionality (`nullity == 1`) of the symmetric contravariant-form space on $V_{(4,1)}$ and the exact rational intertwiner transport $W^T M_S W = 10 \cdot \mathrm{diag}(1, 3/4, 2/3, 5/8)$ ($\det W = 5$, $c_{q=1} = 1/10$) between the Braden–Northover Hodge Gram $M_S = 5 I_4 - J_4$ and the Hoefsmit diagonal Gram.
- Kept at `status: in-progress` pending PR merge and owner review.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
`QOU/AlphaEM/StdBlockHoefsmitMarkovSchur.lean` was never merged (its batch PR closed), so it is not on main; the claim above does not hold for main. The S5 standard-representation commutant and invariant form are in `MathlibExt/RepresentationTheory/SymFiveStandard.lean` (qou-5rmx), which may serve the Schur-uniqueness step.

## Round-3 note 2026-12-15

Math: an alpha_EM / Stokes / Bring-period keystone item. Grouped on round-3 card R3-B (alpha_EM and Stokes keystone) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-B routing 2026-12-15
Re-checked on main; not answered. Routed (ranked) per /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/keystone-handoff.md.


## 2026-12-22 claim (thread "Build Riemann-surface and Bring Lean layer", branch claude/bring-schur-q1-91dt9i)
Claimed (coordinator pick). Plan: Lean only, ring-first. At q = 1 the Hoefsmit (4,1) block is the S₅ standard representation; an explicit integer intertwiner to the χ₆ basis of #17097 carries its invariant (Markov) form to a multiple of the Hodge form P, by the invariant-form uniqueness `BringSiegelFixedLine.fixed_iff`. No q₀ numerics, no paper change; owner card before any PR.

- 2026-12-22 finding: the Schur core is already on main (HeckeTemperleyLieb/MatrixSchurCommutant, QOU/MassTheory/TauS5EquivarianceReduction.markovGram_transports_to_hodge), plus the ring-first χ₆ invariant-form uniqueness BringSiegelFixedLine.fixed_iff (#17097). The open input is the HeckeSideS5Symmetry premise at q₀ (Tits *-iso on the (4,1) block): an α_EM identification on the owner's card in thread "Build Riemann-surface and Bring Lean layer". A q = 1 instance would be the trivial case; not built. Claim released → todo.
