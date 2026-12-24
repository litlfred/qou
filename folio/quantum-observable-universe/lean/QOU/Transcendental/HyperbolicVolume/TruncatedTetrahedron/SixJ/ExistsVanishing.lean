import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The vanishing factor has a simple zero

Archimedean step: T3 exists_vanishing

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

/-- The vanishing factor `r^n - r⁻ⁿ` has a simple zero with derivative of absolute value `n`. -/
theorem exists_vanishing {n : ℕ} {q₀ : ℂ} (hslit : q₀ ∈ Complex.slitPlane)
    (hroot : q₀ ^ (1 / 2 : ℂ) = root n) (hq1 : q₀ ^ n = 1) (hqn : ‖q₀‖ = 1) :
    ∃ G : ℂ → ℂ, AnalyticAt ℂ G q₀ ∧ ‖G q₀‖ = n ∧ ∀ᶠ q in 𝓝 q₀,
      (q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹ = (q - q₀) * G q := by
  have hrn : ‖root n‖ = 1 := by
    rw [root, show (Real.pi : ℂ) * Complex.I / n = ((Real.pi / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  let ρ : ℂ → ℂ := fun q => q ^ (1 / 2 : ℂ)
  have hρq : ρ q₀ = root n := hroot
  have hρ : AnalyticAt ℂ ρ q₀ := AnalyticAt.cpow analyticAt_id analyticAt_const hslit
  have hρ0 : ρ q₀ ≠ 0 := by
    rw [hρq]
    exact Complex.exp_ne_zero _
  let G : ℂ → ℂ := fun q => (∑ i ∈ range n, q ^ i * q₀ ^ (n - 1 - i)) / ρ q ^ n
  have hG : AnalyticAt ℂ G q₀ :=
    (Finset.analyticAt_fun_sum _ fun i _ => (analyticAt_id.pow i).mul analyticAt_const).div
      (hρ.pow n) (pow_ne_zero _ hρ0)
  have hGn : ‖G q₀‖ = n := by
    have : ∑ i ∈ range n, q₀ ^ i * q₀ ^ (n - 1 - i) = n * q₀ ^ (n - 1) := by
      rw [sum_congr rfl fun i hi => by
        rw [← pow_add, show i + (n - 1 - i) = n - 1 by have := mem_range.1 hi; omega]]
      simp
    change ‖(∑ i ∈ range n, q₀ ^ i * q₀ ^ (n - 1 - i)) / ρ q₀ ^ n‖ = n
    rw [this, hρq, norm_div, norm_mul, norm_pow, norm_pow, hqn, hrn]
    simp
  refine ⟨G, hG, hGn, ?_⟩
  filter_upwards [hρ.continuousAt.eventually_ne hρ0] with q hq3
  have hsq : ρ q ^ 2 = q := by
    change (q ^ (1 / 2 : ℂ)) ^ 2 = q
    rw [← Complex.cpow_nat_mul]
    norm_num
  change ρ q ^ n - (ρ q ^ n)⁻¹ = _
  have hp : ρ q ^ n ≠ 0 := pow_ne_zero _ hq3
  change _ = (q - q₀) * ((∑ i ∈ range n, q ^ i * q₀ ^ (n - 1 - i)) / ρ q ^ n)
  rw [← mul_div_assoc, mul_comm (q - q₀), geom_sum₂_mul, hq1, eq_div_iff hp, sub_mul,
    inv_mul_cancel₀ hp, ← mul_pow, ← pow_two, hsq]

end QOU.HyperbolicVolume.TruncatedTetrahedron
