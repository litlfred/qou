import QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod.PhiEquationIffFour

/-!
# Φ on the period side: both measures carry the same `G_m` period

Bean `qou-l4t2`, epic 08a2 (germ route). Owner (2026-12-04): *"try all"*. Exploration only:
this file adds **no instance** of `GermPeriodShare` and constructs no term of it. Φ stays open
and owner-gated.

Φ is the equation `channelCount · μ₁ = a₀`. Both sides contain a `π`. This file shows that the
two `π`s are **the same period**: the period `2πi` of the `G_m` form `dq/q` over its vanishing
cycle (`GmPeriod.gm_period`). With that, Φ becomes a rational statement about counts.

* `vanishingPeriodSum`, `norm_vanishingPeriodSum`: in a maximal degeneration of a genus-`g`
  curve there are `g` vanishing cycles, each a `G_m` loop with period `2πi` (Picard–Lefschetz;
  Mumford–Schottky). Their total period has norm `π · b₁`, `b₁ = 2g`.
* `bettiMeasure_eq_inv_vanishingPeriod`: the owner-adopted Betti `μ₁ = 1/(π b₁)` is
  `1 / ‖total vanishing period‖` at `g = 4`.
* `phi_equation_iff_four`: with these readings, the Φ **equation**
  `channelCount · (1/‖Σ periods‖) = a₀` holds iff `g = 4`; the period cancels identically
  (`share_iff_count`).
* `four_cycles_of_germPeriodShare`: given Φ as a hypothesis (class argument, not constructed),
  the degeneration has exactly `4` vanishing cycles.

What this does **not** prove: that the germ holonomy's degeneration *is* the maximal
degeneration of Bring's curve, i.e. that the 4 vanishing cycles are what the heat kernel's
`channelCount × 2` counts. That identification is the remaining content of Φ.

-- Ref: [mumford1972] D. Mumford, An analytic construction of degenerating curves over complete
--   local rings, Compositio Math. 24 (1972) 129–174 (maximal degeneration: g vanishing cycles,
--   each locally a `G_m`, Schottky uniformisation).
-- Ref: [gerritzen-vdput1980] L. Gerritzen, M. van der Put, Schottky Groups and Mumford Curves,
--   LNM 817, Springer 1980.
-- Ref: [lamotke1981] K. Lamotke, The topology of complex projective varieties after
--   S. Lefschetz, Topology 20 (1981) 15–51 (vanishing cycles, Picard–Lefschetz formula).
-- Ref: [clemens1980] C. H. Clemens, A Scrapbook of Complex Curve Theory, Plenum 1980, Ch. 2
--   (period of a holomorphic form over the vanishing cycle of a node is 2πi · residue).
-- Ref: [silverman1994] J. Silverman, Advanced Topics in the Arithmetic of Elliptic Curves,
--   GTM 151, Ch. V (Tate curve; at the cusp `dx/(2y+x) ↦ dt/t`).
-- Ref: [kohno1987] T. Kohno, Monodromy representations of braid groups and Yang–Baxter
--   equations, Ann. Inst. Fourier 37 (1987) 139–160 (Burau at `e^{2πiα}` = hypergeometric
--   monodromy; `α = ½` ↔ `dx/y`).
-- Ref: [leitner2026] Ch. mass-theory, per-loop measure (R2, phase-4 identification).
No measured value enters.

The earlier steps of this file are a chain of modules under `PhiVanishingCyclePeriod/`, one
archimedean step each (issue #12834).

Archimedean step: T1 four_cycles_of_germPeriodShare
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- **Given Φ (as a hypothesis), the degeneration has four vanishing cycles.** The class is an
argument; no term of it is built. -/
theorem four_cycles_of_germPeriodShare (g : ℕ) (hg : g ≠ 0)
    [h : GermPeriodShare (1 / ‖vanishingPeriodSum g‖) flatLeadingCoeff] : g = 4 :=
  (phi_equation_iff_four g hg 1 one_pos).mp h.share

end PhiVanishingCyclePeriod
end QOU.Archimedean
