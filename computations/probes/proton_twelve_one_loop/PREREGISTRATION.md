# Pre-registration: the 1-loop invariants of the proton's 3-manifolds against the 12

**Date:** 2026-12-15. Written and committed before the probe runs.
**Thread:** "Plan the attack on the proton mass law". Plan: `docs/audits/2026-12-15-proton-law-plan-of-attack.md` (PR #14717), candidate B. Bean qou-694w (derive the 12).

## Question

In the restated identity `ħ_q²·π = m_e·(F_Bor·ι(4[ζ]) − 12ħ_q²)`, the `12` is a weight-0 rational next to the regulator of a weight-2 class. The next term of the same hyperbolic object in the perturbative expansion (Dimofte–Garoufalidis 2013, eq. (1.3)–(1.4)) is the 1-loop invariant `τ_M`, which is an algebraic number in the invariant trace field. Is `12` the 1-loop invariant of one of the proton's 3-manifolds, with no added factor?

## Literature

Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013), arXiv:1202.6268, Definition 1.2: `τ = ±½ det(A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{−f}`, and §3.1: `τ_{4₁} = ±½√−3`. The 1-loop conjecture for fundamental shadow links, the Borromean rings included, is pandey-wong-2023; the corpus already records that the Borromean 1-loop constant has zero ħ-derivative (`proton-muon-stokes-ahat-and-factor-two`), but nobody has compared its value with the 12.

## Objects (fixed now)

- M1 = `4₁` (SnapPy `m004`). This is the **gate**: the probe must reproduce `|τ|² = 3/4`. If it does not, the probe is wrong and nothing else is reported.
- M2 = `m203`, the mapping torus `M_V` of `V = σ₁σ₂⁻¹`, whose class is `4[ζ]`.
- M3 = the Borromean rings complement (SnapPy `L6a4`).

Shapes: the discrete faithful (complete) structure from SnapPy 3.3.2, with the default triangulation and the default peripheral curves; the meridian of each cusp is the row added to the Neumann–Zagier matrix. `τ` uses Definition 1.2 with the combinatorial flattening dropped. It only changes the phase, so only `|τ|` is used.

## Arms (6 numbers, fixed now)

For each Mi: `a(Mi) = |τ_Mi|²` and `b(Mi) = |τ_Mi|⁻²`.

## Pass rule (fixed now)

A **hit** needs an arm equal to 12, recognised as an exact rational with height ≤ 1000 at 40 digits, and `|c − 12| ≤ 10⁻³`. No integer multiplier may be added after the run. Anything else is a miss, and all six values are reported. Given the many readings of 12 already on record, even a hit is a reading to put on an owner card, not a derivation. No measured value enters.
