import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.AnalyticOnNhdDslope
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 5 of 8: `deriv_ne_zero_orbit_of_theta_multiplier`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv_ne_zero_orbit_of_theta_multiplier
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- For `Θ` holomorphic on `ℂ \ {0}` satisfying `Θ (p * z) = m * z * Θ z` (`p ≠ 0`, `m ≠ 0`),
simplicity of a zero `w₀ ≠ 0` (`Θ w₀ = 0`, `deriv Θ w₀ ≠ 0`) propagates to every point `p ^ k * w₀`
along its `p`-orbit. -/
theorem deriv_ne_zero_orbit_of_theta_multiplier {Θ : ℂ → ℂ} {p m w₀ : ℂ}
    (hp : p ≠ 0) (hm : m ≠ 0) (hw₀ : w₀ ≠ 0)
    (hΘ : DifferentiableOn ℂ Θ {(0 : ℂ)}ᶜ)
    (hΘ_mul : ∀ z : ℂ, z ≠ 0 → Θ (p * z) = m * z * Θ z)
    (hΘ0 : Θ w₀ = 0) (hd0 : deriv Θ w₀ ≠ 0) (k : ℤ) :
    Θ (p ^ k * w₀) = 0 ∧ deriv Θ (p ^ k * w₀) ≠ 0 := by
  have hstep_deriv : ∀ w : ℂ, w ≠ 0 → Θ w = 0 →
      p * deriv Θ (p * w) = m * w * deriv Θ w := by
    intro w hw h0
    have hev : (fun z => Θ (p * z)) =ᶠ[𝓝 w] fun z => m * (z * Θ z) := by
      filter_upwards [isOpen_ne.mem_nhds hw] with z hz
      simpa [mul_assoc] using hΘ_mul z hz
    have hd_eq : deriv (fun z => Θ (p * z)) w = deriv (fun z => m * (z * Θ z)) w :=
      hev.deriv_eq
    rw [deriv_comp_mul_left, smul_eq_mul] at hd_eq
    have hdΘw : DifferentiableAt ℂ Θ w :=
      hΘ.differentiableAt (isOpen_compl_singleton.mem_nhds hw)
    have hdR : HasDerivAt (fun z : ℂ => m * (z * Θ z))
        (m * (1 * Θ w + w * deriv Θ w)) w :=
      ((hasDerivAt_id w).mul hdΘw.hasDerivAt).const_mul m
    rw [hdR.deriv, h0] at hd_eq
    linear_combination hd_eq
  induction k using Int.induction_on with
  | zero => simpa using ⟨hΘ0, hd0⟩
  | succ n ih =>
    obtain ⟨hz_n, hd_n⟩ := ih
    have hwn : p ^ (n : ℤ) * w₀ ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hw₀
    have hrew : p ^ ((n : ℤ) + 1) * w₀ = p * (p ^ (n : ℤ) * w₀) := by
      rw [zpow_add_one₀ hp, mul_comm (p ^ (n : ℤ)) p, mul_assoc]
    rw [hrew]
    refine ⟨by rw [hΘ_mul _ hwn, hz_n, mul_zero], ?_⟩
    intro h0
    have hsd := hstep_deriv _ hwn hz_n
    rw [h0, mul_zero] at hsd
    exact mul_ne_zero (mul_ne_zero hm hwn) hd_n hsd.symm
  | pred n ih =>
    obtain ⟨hz_n, hd_n⟩ := ih
    set u : ℂ := p ^ (-(n : ℤ) - 1) * w₀ with hudef
    have hu0 : u ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) hw₀
    have hpu : p * u = p ^ (-(n : ℤ)) * w₀ := by
      rw [hudef, ← mul_assoc, mul_comm p _, ← zpow_add_one₀ hp]
      congr 2
      omega
    have hΘu : Θ u = 0 := by
      have := hΘ_mul u hu0
      rw [hpu, hz_n] at this
      rcases mul_eq_zero.mp this.symm with h1 | h2
      · exact absurd h1 (mul_ne_zero hm hu0)
      · exact h2
    refine ⟨hΘu, ?_⟩
    intro hdu
    have hsd := hstep_deriv u hu0 hΘu
    rw [hpu, hdu, mul_zero] at hsd
    exact mul_ne_zero hp hd_n hsd
end MultiplicativeEllipticLiouville
