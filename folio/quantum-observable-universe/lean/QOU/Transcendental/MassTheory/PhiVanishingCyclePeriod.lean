import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.MassTheory.GaussMassPolarSplit
import QOU.MassTheory.PerLoopMeasureBettiRoute
import QOU.MassTheory.EmPerLoopMeasureConditional

/-!
# Φ on the period side: both measures carry the same `G_m` period

Bean `qou-l4t2`, epic 08a2 (germ route). Owner (2026-12-04): *"try all"*. Exploration only:
this file adds **no instance** of `GermPeriodShare` and constructs no term of it. Φ stays open
and owner-gated.

Φ is the equation `channelCount · μ₁ = a₀`. Both sides contain a `π`. This file shows that the
two `π`s are **the same period**: the period `2πi` of the `G_m` form `dq/q` over its vanishing
cycle (`GmPeriod.gm_period`). With that, Φ becomes a rational statement about counts.

* `gmForm_pullback_angle`: along the angle `θ ↦ e^{iθ}`, the form `dq/q` pulls back to `i dθ`.
* `gm_period_eq_angle_integral`: `∮ dq/q = ∫_0^{2π} i dθ` (the pullback, integrated).
* `angleLength_eq_norm_gmPeriod`: the angle factor `2π` of the Gaussian mass
  (`GaussMassPolarSplit`) is `‖∮ dq/q‖`.
* `leadingCoeff_eq_period`: `a₀ = t / M(t) = t / (‖∮ dq/q‖ · radialMass t)`.
* `vanishingPeriodSum`, `norm_vanishingPeriodSum`: in a maximal degeneration of a genus-`g`
  curve there are `g` vanishing cycles, each a `G_m` loop with period `2πi` (Picard–Lefschetz;
  Mumford–Schottky). Their total period has norm `π · b₁`, `b₁ = 2g`.
* `bettiMeasure_eq_inv_vanishingPeriod`: the owner-adopted Betti `μ₁ = 1/(π b₁)` is
  `1 / ‖total vanishing period‖` at `g = 4`.
* `phi_equation_iff_cycle_count`: with these readings, the Φ **equation**
  `channelCount · (1/‖Σ periods‖) = a₀` holds iff `g = channelCount · radialMass t / t`. The
  period cancels identically. `phi_equation_iff_four`: iff `g = 4`.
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

theorem norm_gmPeriod : ‖gmPeriod‖ = 2 * π := by
  rw [gmPeriod_eq, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
    Complex.norm_two, Real.norm_eq_abs, abs_of_pos pi_pos]

/-- **`dq/q = i dθ`.** The `G_m` form pulled back along the angle `θ ↦ e^{iθ}` is `i`. -/
theorem gmForm_pullback_angle (θ : ℝ) :
    deriv (circleMap 0 1) θ * (circleMap 0 1 θ)⁻¹ = I := by
  have h0 : circleMap (0 : ℂ) 1 θ ≠ 0 := circleMap_ne_center one_ne_zero
  rw [deriv_circleMap]
  field_simp

/-- **The period is the angle integral of `i`.** -/
theorem gm_period_eq_angle_integral :
    gmPeriod = ∫ _θ in (0 : ℝ)..2 * π, I := by
  unfold gmPeriod circleIntegral
  refine intervalIntegral.integral_congr fun θ _ => ?_
  simp only [smul_eq_mul]
  exact gmForm_pullback_angle θ

/-- **The angle factor of `M(t)` is the norm of the `G_m` period.** -/
theorem angleLength_eq_norm_gmPeriod : angleLength = ‖gmPeriod‖ := by
  rw [angleLength_eq, norm_gmPeriod]

/-- `i · angleLength = ∮ dq/q`. -/
theorem I_mul_angleLength : I * (angleLength : ℂ) = gmPeriod := by
  rw [angleLength_eq, gmPeriod_eq]; push_cast; ring

/-- **The Gaussian mass is period × radius.** -/
theorem gaussMass_eq_period_mul_radial (t : ℝ) : gaussMass t = ‖gmPeriod‖ * radialMass t := by
  rw [gaussMass_angle_radius, angleLength_eq_norm_gmPeriod, mul_comm]

/-- **`a₀` in period form:** `a₀ = t / (‖∮ dq/q‖ · radialMass t)`. -/
theorem leadingCoeff_eq_period (t : ℝ) :
    leadingCoeff t = t / (‖gmPeriod‖ * radialMass t) := by
  unfold leadingCoeff; rw [gaussMass_eq_period_mul_radial]

/-- The total period of `g` vanishing cycles, each a `G_m` loop. -/
noncomputable def vanishingPeriodSum (g : ℕ) : ℂ := ∑ _j : Fin g, gmPeriod

theorem vanishingPeriodSum_eq (g : ℕ) : vanishingPeriodSum g = g * (2 * π * I) := by
  simp [vanishingPeriodSum, gmPeriod_eq]

/-- **Total vanishing period = `π · b₁`.** -/
theorem norm_vanishingPeriodSum (g : ℕ) :
    ‖vanishingPeriodSum g‖ = π * QOU.Archimedean.firstBettiP (g : ℝ) := by
  unfold vanishingPeriodSum
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
    norm_gmPeriod, Complex.norm_natCast, QOU.Archimedean.firstBettiP]
  ring

/-- **The Betti `μ₁` is the inverse total vanishing period** (`g = 4`, Bring). -/
theorem bettiMeasure_eq_inv_vanishingPeriod :
    bettiMeasure (π : ℝ) = 1 / ‖vanishingPeriodSum 4‖ := by
  rw [bettiMeasure_eq, Ring.inverse_eq_inv, ← one_div, norm_vanishingPeriodSum,
    QOU.Archimedean.firstBettiP]
  push_cast; ring_nf

/-- Algebraic core: for a nonzero period `P`, `2/(g P) = t/(P R)` iff `g = 2R/t`. -/
theorem share_iff_count (P g t R : ℝ) (hP : P ≠ 0) (hg : g ≠ 0) (ht : t ≠ 0) (hR : R ≠ 0) :
    2 * (1 / (P * g)) = t / (P * R) ↔ g = 2 * (R / t) := by
  constructor
  · intro h
    field_simp at h ⊢
    linarith
  · intro h
    rw [h]; field_simp

/-- **Φ equation ↔ cycle count.** With `μ₁ = 1/‖Σ vanishing periods‖` and `a₀` the Gaussian
leading coefficient, the Φ equation holds iff `g = channelCount · radialMass t / t`.
The `G_m` period cancels. (An equation, not the class.) -/
theorem phi_equation_iff_cycle_count (g : ℕ) (hg : g ≠ 0) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔
      (g : ℝ) = channelCount * (radialMass t / t) := by
  have hP : ‖gmPeriod‖ ≠ 0 := by rw [norm_gmPeriod]; positivity
  have hR : radialMass t ≠ 0 := by rw [radialMass_eq t ht]; positivity
  have hnorm : ‖vanishingPeriodSum g‖ = ‖gmPeriod‖ * g := by
    rw [norm_vanishingPeriodSum, norm_gmPeriod, QOU.Archimedean.firstBettiP]; ring
  rw [channelCount_eq_two, hnorm, leadingCoeff_eq_period]
  exact share_iff_count _ _ _ _ hP (by exact_mod_cast hg) ht.ne' hR

/-- **Φ equation ↔ four vanishing cycles** (`channelCount · radialMass t / t = 2 · 2`). -/
theorem phi_equation_iff_four (g : ℕ) (hg : g ≠ 0) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖vanishingPeriodSum g‖) = leadingCoeff t ↔ g = 4 := by
  rw [phi_equation_iff_cycle_count g hg t ht, channelCount_eq_two, radialMass_eq t ht]
  have : (2 : ℝ) * (2 * t / t) = 4 := by field_simp; ring
  rw [this]; exact_mod_cast Iff.rfl

/-- **Given Φ (as a hypothesis), the degeneration has four vanishing cycles.** The class is an
argument; no term of it is built. -/
theorem four_cycles_of_germPeriodShare (g : ℕ) (hg : g ≠ 0)
    [h : GermPeriodShare (1 / ‖vanishingPeriodSum g‖) flatLeadingCoeff] : g = 4 :=
  (phi_equation_iff_four g hg 1 one_pos).mp h.share

end PhiVanishingCyclePeriod
end QOU.Archimedean
