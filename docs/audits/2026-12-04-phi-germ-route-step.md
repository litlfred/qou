# Φ (08a2, germ route): both measures carry the same `G_m` period

Date: 2026-12-04. Bean `qou-l4t2`, epic 08a2. Owner: *"try all"*. Exploration only:
no instance of `GermPeriodShare`, no term of it constructed, no core change. Φ stays open.

## Literature

- D. Mumford, *An analytic construction of degenerating curves over complete local rings*,
  Compositio Math. 24 (1972) 129–174. A maximal degeneration of a genus-`g` curve has `g`
  vanishing cycles; near each node the curve is locally `G_m` (Schottky uniformisation).
- L. Gerritzen, M. van der Put, *Schottky Groups and Mumford Curves*, LNM 817 (1980).
- K. Lamotke, *The topology of complex projective varieties after S. Lefschetz*, Topology 20
  (1981) 15–51. Vanishing cycles and the Picard–Lefschetz formula.
- C. H. Clemens, *A Scrapbook of Complex Curve Theory* (1980), Ch. 2. The period of a
  holomorphic form over the vanishing cycle of a node is `2πi` times its residue.
- J. Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, GTM 151, Ch. V. Tate
  curve; at the cusp `dx/(2y+x) ↦ dt/t` (Lean: `QOU/GaussManin/TateCurveCusp.lean`).
- T. Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann. Inst.
  Fourier 37 (1987) 139–160. Burau at `e^{2πiα}` is hypergeometric monodromy; `α = ½` ↔ `dx/y`
  (Lean: `HeckeBurauCusp.lean`, `TwistedLegendrePicardFuchs.lean`).

## Result (Lean)

File: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/PhiVanishingCyclePeriod.lean`
(namespace `QOU.Archimedean.PhiVanishingCyclePeriod`). Sorry-free; axioms `propext`,
`Classical.choice`, `Quot.sound` only.

1. `gmForm_pullback_angle`, `gm_period_eq_angle_integral`: `dq/q` pulls back to `i dθ` along
   `θ ↦ e^{iθ}`, so `∮ dq/q = ∫₀^{2π} i dθ`.
2. `angleLength_eq_norm_gmPeriod`, `I_mul_angleLength`: the angle factor `2π` of the Gaussian
   mass `M(t) = 2π · 2t` (`GaussMassPolarSplit`) is `‖∮ dq/q‖`.
3. `gaussMass_eq_period_mul_radial`, `leadingCoeff_eq_period`:
   `a₀ = t / (‖∮ dq/q‖ · radialMass t)`.
4. `vanishingPeriodSum`, `norm_vanishingPeriodSum`: `g` vanishing cycles, each a `G_m` loop,
   have total period of norm `π · b₁`, `b₁ = 2g`.
5. `bettiMeasure_eq_inv_vanishingPeriod`: the owner-adopted Betti `μ₁ = 1/(π b₁)` equals
   `1/‖total vanishing period‖` at `g = 4`.
6. `phi_equation_iff_cycle_count`, `phi_equation_iff_four`: with these readings, the Φ equation
   `channelCount · μ₁ = a₀` holds iff `g = channelCount · radialMass t / t = 2 · 2 = 4`. The
   `G_m` period cancels identically.
7. `four_cycles_of_germPeriodShare`: Φ (taken as a class argument) forces `g = 4`.

So the transcendental content of Φ is now proved: both sides carry the same period `2πi` of
`dq/q`. What is left of Φ is a rational count.

## What is still open

- **The identification.** That the germ holonomy's degeneration is the maximal (Mumford)
  degeneration of Bring's curve, so that its `g = 4` vanishing cycles are exactly what the heat
  kernel's `channelCount × radialMass/t = 2 × 2` counts. The numbers agree (Bring `g = 4` is
  derived), but the agreement is not a derivation. Choosing it because the numbers agree would
  be a fit, and is not done.
- **Which form.** The proof uses `dq/q` (Tate cusp, `G_m`). The Kohno/Legendre `α = ½` form
  `dx/y` has vanishing period `2π·(±1)` after the residue `1/√(−1)` (Clemens Ch. 2); matching
  the two normalisations through `TwistedLegendrePicardFuchs` is not formalised.
- **Bring's degeneration.** A Lean model of a maximal degeneration of Bring's curve (stable
  graph with `b₁(graph) = 4`) is not built; `vanishingPeriodSum` only takes the count `g`.
