# The two-loop form of 1/α: what is proved, what is independent, what is missing (2026-12-23, extended 2026-12-24)

Conjecture: `conj:alpha-em-two-loop-bloch-schwinger`. Beans `qou-3l2l`, `qou-l4t2`, `qou-amvo`.
No measured value enters any statement or proof, and nothing is fitted.

## Summary

The conjecture is **not proved and not refuted**. Write, for `q > 1`,

`1/α = T + α H (1 − h² α) + c α²`, with `T = q[9][10] + 2/(3π)`, `H = [2]/(8π)`, `h = q − q⁻¹`.

The conjecture says `c = H Δ/(8π)`, where `Δ = ζ(3) − Li₃(q⁻²)`. Its rival (Form B) says `c = 0`.

1. **Independence.** For every `q > 1` and every `c ≥ 0` the equation has exactly one solution with
   `0 < α` and `T α ≤ 1`, and different `c` give different `α`. So the tree term, the zero mode, the
   one-loop factor and `c ≥ 0` do not decide `c`: at each `q` there is a solution that satisfies the
   conjecture and one that does not. This is independence from *these* statements. The quantum-universe axioms do not
   mention `α`, so they say nothing about `c` until a definition of `α` ties the two together.
2. **The statement needs one more condition.** With `α > 0` alone it does not name one number. When
   `π < 48 h` (this holds for every `q ≥ 1.04`) there is a second positive solution, with `T α > 1`.
   The condition `T α ≤ 1` is now part of the conjecture (owner card, 2026-12-23). The solution then exists and is unique for every `q > 1`
   (before: existence only, for `q ≤ 2`).
3. **The two-loop term breaks the q ↔ q⁻¹ symmetry of the one-loop term.** `[2](1 − h² α)` is a
   Laurent polynomial invariant under `q ↦ q⁻¹`. Neither `Δ` nor `c` agrees near `q = 1`, `q > 1`, with
   any function of `log q` that is even and differentiable at `0`. An invariant extension exists only with a corner at
   `q = 1`, that is, in `|log q|`.
4. **What restores the symmetry.** For `0 < ħ = log q < π`, `Δ = (π²/3)ħ − (2/3)ħ³ + E(ħ)` with `E`
   even and differentiable at `0`. The odd bracket is the polynomial that backup B1 of the
   2026-12-13 audit (the genus-zero Chern–Simons free energy) subtracts, so `E` is B1.
5. **Exactly one Bose mode.** A thermal line with log-trace weights `cₙ` gives `Σ cₙ(1 − q^{−2n})/n³`.
   One Bose mode gives `Δ`. The quantum plane gives `2Δ`, and one Fermi mode gives less than `Δ`; for
   `q > 1` both contradict the conjecture.
6. **The mode content is forced (2026-12-24).** At any one `q > 1`, a line with `b` Bose and `f` Fermi
   modes has slot `b Δ(q) + f (Δ(q) − Δ(q²)/4)`. This equals `Δ(q)` only for `b = 1`, `f = 0`.
   *Why:* `0 < Δ(q²) < 2 Δ(q)`, so a Fermi mode counts more than a half and less than a whole.
7. **A gauge field on the contact space has one mode (2026-12-24).** The line lives on a plane and the
   Reeb direction, three directions in all. The Lorenz condition removes one and gauge removes one, so
   a massless gauge field keeps `3 − 2 = 1`. If it is Bose, its slot is `Δ` exactly.
8. **The second factor `1/(8π)` is a count of plane modes times `1/4` (2026-12-24).** Let `F` be the
   change of the free energy per unit area of that Bose mode, with the usual count `d²k/(2π)²`, when
   the weight `q⁻²` per quantum is removed. Then `F = Δ/(2π)` and `c = (H/4) F`. Outside `H` no further `π` is needed.

## What exactly is missing

To derive `c = H Δ/(8π)` one now needs these four statements. None follows from the statements listed in
item 1.

| Missing statement | Status |
|---|---|
| **A. Slot.** The α² term is a thermal free energy at all, in the form `c = r H F` | premise. The equation for `α` is not yet derived from a functional whose second order could be computed, so there is nothing to compare `F` with |
| **B. Carrier.** The field is a Bose gauge field on the three-dimensional contact space | premise. It replaces three earlier ones: one mode, Bose statistics in place of the quantum plane, one species |
| **C. Continuum.** The plane of momenta is the continuum plane | premise. On a lattice the sum is not `Li₃` at any fixed spacing |
| **D. The number `r = 1/4`.** | premise. It is `1/g` for genus `g = 4` when the 8 is read as `b₁ = 2g` |

What B replaces, and why:

- *One mode.* This was a separate premise on 2026-12-23. It now follows from B by item 7.
- *One species.* The naive first-order lattice symbol has four zeros on the plane, hence four species.
  The Laplacian, which is the symbol of a Bose field, has one zero (`laplacian_one_zero`,
  `naive_four_zeros`). So a Bose field needs no Wilson term.
- *Statistics.* `BoseFromQSymmetric` takes the quantum plane, which has two modes and gives `2Δ`. That
  route is excluded. The q-symmetric algebra of the rank-one transverse line is a polynomial ring in
  one variable, which is one Bose mode (`bose_mode`). The sign of the braiding on that line is not
  derived: it is part of B.

**B is in tension with the Lamb shift.** `PhotonPolarisationCount` and the Lamb inputs take the photon
on a `3 + 1`-dimensional space, with two polarisations. There a thermal sum runs over three momentum
directions and has order `Li₄`, not `Li₃`. Two polarisations over plane momenta would give `2Δ`, which
item 6 excludes. That is also what dimensional reduction gives: a gauge field in three dimensions plus a
scalar. So the line of the two-loop term is not the photon of the Lamb shift taken over unchanged. Either
something removes the component normal to the contact space, or the line is another field. Neither is
derived.

Items 3 and 4 give a choice to the owner. The 2026-12-18 electroweak ruling chose `h²` over `(1 − q⁻¹)²`
because the law is invariant under `q ↦ q⁻¹`. If the same requirement, with smoothness at `q = 1`, is
put on the two-loop term, the conjecture's `c` fails it and the odd polynomial must be subtracted. The thermal
line gives no such polynomial, so the two principles disagree. The tree term `q[9][10]` is not
invariant either, so the symmetry is not a property of the whole equation, and items 3 and 4 do not
refute the conjecture.

The two-loop term is not read here as the exchange of a virtual photon (ruling of 2026-11-16). The
line is a thermal line; which physical object carries it is missing statement B.

## Lean

Directory `QOU/Transcendental/MassTheory/FormCTwoLoopIndependence/`, and
`QOU/Core/TwoLoopCubicWindow.lean`, `QOU/Core/PlaneSpeciesCount.lean`, `QOU/Observations/PhotonPolarisationCount.lean` (over commutative rings). One analytic theorem per file.

| Result | Theorem |
|---|---|
| at most one root in the window | `TwoLoopCubicWindow.root_unique` |
| one solution for each `c ≥ 0`; `c` determined by `α` | `existsUnique_window`, `coeff_injective` |
| conjecture and its negation both satisfiable | `independent` |
| existence and uniqueness for the conjecture | `FormCInWindow`, `formCInWindow_existsUnique` |
| second positive solution | `formC_second_root` |
| no smooth invariant extension | `deltaB3_no_even_extension`, `formCCoeff_no_even_extension` |
| odd and even parts | `deltaB3_eq_odd_add_even`, `evenPart_neg`, `evenPart_hasDerivAt` |
| both series as located cuts, with explicit rates | `evenPart_convergesTo`, `modeSlot_convergesTo` |
| mode count | `modeSlot_bose`, `modeSlot_qplane`, `modeSlot_fermi_lt`, `formC_excludes_two_modes_and_fermi` |
| mode content forced | `deltaB3_sq_lt`, `modeSlot_mixed`, `mode_content_unique` |
| one transverse mode, one species | `PhotonPolarisationCount.contactTransverseEquiv`, `finrank_contactTransverse`, `laplacian_one_zero`, `naive_four_zeros` (over commutative rings) |
| the gauge line gives `Δ` | `gauge_line_slot` |
| the coefficient as a free energy | `formCCoeff_eq_phase_space` |

## Literature and earlier audits

Kapusta–Gale, *Finite-Temperature Field Theory*, ch. 2–3 (a massless boson in `D` dimensions has a
free energy of order `Li_D`; as cited in the 2026-12-04 audit, not re-read here); DLMF §25.12 (expansion of `Li₃` near 1); Gopakumar–Vafa, hep-th/9811131, §3.1 (as cited in the
2026-12-13 audit; not re-read here). Earlier audits:
[`2026-12-13-formc-two-loop-coefficient.md`](2026-12-13-formc-two-loop-coefficient.md),
[`2026-12-22-two-loop-c2-resummation-scoping.md`](2026-12-22-two-loop-c2-resummation-scoping.md).
The second root of the analogous electroweak cubic is noted in `QOU/Nuclear/BetaDecayConjectureAudit.lean`.
