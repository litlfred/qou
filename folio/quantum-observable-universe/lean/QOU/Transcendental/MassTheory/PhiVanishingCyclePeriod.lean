import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.MassTheory.GaussMassPolarSplit
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.MassTheory.EmPerLoopMeasureConditional
import QOU.Core.PhiShareIffCount
import QOU.Core.PeriodPhaseAlgebra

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
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod
open GaussMassPolarSplit HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.PerLoopMeasureBettiRoute

/-- The `G_m` period `∮_{|q|=1} dq/q`. -/
noncomputable def gmPeriod : ℂ := ∮ z in C(0, 1), z⁻¹

theorem gmPeriod_eq : gmPeriod = 2 * π * I := gm_period

/-- The total period of `g` vanishing cycles, each a `G_m` loop. -/
noncomputable def vanishingPeriodSum (g : ℕ) : ℂ := ∑ _j : Fin g, gmPeriod

/-- **Total vanishing period = `π · b₁`.** -/
theorem norm_vanishingPeriodSum (g : ℕ) :
    ‖vanishingPeriodSum g‖ = π * QOU.Archimedean.firstBettiP (g : ℝ) := by
  have h : (gmPeriod : ℂ) = ((2 * π : ℝ) : ℂ) * I := by rw [gmPeriod_eq]; push_cast; ring
  unfold vanishingPeriodSum
  rw [h, QOU.Archimedean.PhiKohnoNormalisation.norm_sum_const_real_mul_I, abs_of_pos (by positivity), QOU.Archimedean.firstBettiP]
  ring

/-- **The Betti `μ₁` is the inverse total vanishing period** (`g = 4`, Bring). -/
theorem bettiMeasure_eq_inv_vanishingPeriod :
    bettiMeasure (π : ℝ) = 1 / ‖vanishingPeriodSum 4‖ := by
  rw [bettiMeasure_eq, Ring.inverse_eq_inv, ← one_div, norm_vanishingPeriodSum,
    QOU.Archimedean.firstBettiP]
  push_cast; ring_nf

/-- **Φ equation ↔ four vanishing cycles** (`channelCount · radialMass t / t = 2 · 2`). The `G_m`
period cancels (`share_iff_count`). -/
theorem phi_equation_iff_four (g : ℕ) (hg : g ≠ 0) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔ g = 4 := by
  have hn : ‖gmPeriod‖ = 2 * π := by
    rw [gmPeriod_eq, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
      Complex.norm_two, Real.norm_eq_abs, abs_of_pos pi_pos]
  have hP : ‖gmPeriod‖ ≠ 0 := by rw [hn]; positivity
  have hR : radialMass t ≠ 0 := by rw [radialMass_eq t ht]; positivity
  have hnorm : ‖vanishingPeriodSum g‖ = ‖gmPeriod‖ * g := by
    rw [norm_vanishingPeriodSum, hn, QOU.Archimedean.firstBettiP]; ring
  have hlc : leadingCoeff t = t / (‖gmPeriod‖ * radialMass t) := by
    unfold leadingCoeff; rw [gaussMass_angle_radius, angleLength_eq, hn, mul_comm]
  have key : (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔
      (g : ℝ) = channelCount * (radialMass t / t) := by
    rw [channelCount_eq_two, hnorm, hlc]
    exact share_iff_count _ _ _ _ hP (by exact_mod_cast hg) ht.ne' hR
  rw [key, channelCount_eq_two, radialMass_eq t ht]
  have : (2 : ℝ) * (2 * t / t) = 4 := by rw [mul_div_assoc, div_self ht.ne']; norm_num
  rw [this]; exact_mod_cast Iff.rfl

/-- **Given Φ (as a hypothesis), the degeneration has four vanishing cycles.** The class is an
argument; no term of it is built. -/
theorem four_cycles_of_germPeriodShare (g : ℕ) (hg : g ≠ 0)
    [h : GermPeriodShare (1 / ‖vanishingPeriodSum g‖) flatLeadingCoeff] : g = 4 :=
  (phi_equation_iff_four g hg 1 one_pos).mp h.share

end PhiVanishingCyclePeriod
end QOU.Archimedean
