import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ConnectionAnnulus
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PowerSeriesDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NormE
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.CoeffAtZeroBound

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 46 of 61: `connection_disk`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T3 connection_disk
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {q : ℂ} {a b : ι → ℂ}

/-- **The connection formula for `_rφ_{r−1}`** on the whole common domain `|∏b/∏a| < |t| < 1`. -/
theorem connection_disk (G : Generic q a b) (hl : ∀ i (s : ℤ), 1 - a i * q ^ s ≠ 0)
    (hb : ∀ i (n : ℕ), 1 - b i * q ^ n ≠ 0) {j0 : ι} (h0 : b j0 = q) {t : ℂ} (h2 : ‖t‖ < 1)
    (hρ : ‖∏ i, b i / a i‖ < ‖t‖) :
    (∏ i, pochInf q (b i) / pochInf q (a i)) * seriesAtZero q a b t * jacobiTheta t q =
      ∑ j, residueConst q a b j * (-(pochInf q q) ^ 3 / jacobiTheta (a j) q) * jacobiTheta (a j * t) q *
        seriesAtInfinity q a b j ((∏ i, b i / a i) / t) := by
  have exists_e : ∀ {t : ℂ}, t ≠ 0 → ∃ z, e z = t := fun {t} ht =>
    ⟨Complex.log t / (2 * Real.pi * Complex.I), by
      rw [e, mul_div_cancel₀ _ Complex.two_pi_I_ne_zero, Complex.exp_log ht]⟩
  have hq0 := G.q0; have hq := G.q1
  set ρ := ∏ i, b i / a i with hρd
  have hρ0 : 0 < ‖ρ‖ := norm_pos_iff.2 (prod_ne_zero_iff.2 fun i _ => div_ne_zero (G.b0 i) (G.a0 i))
  let S : Set ℂ := {z | 0 < z.im} ∩ {z | z.im < -Real.log ‖ρ‖ / (2 * Real.pi)}
  have hpi : 0 < 2 * Real.pi := by positivity
  have hS : ∀ z, z ∈ S ↔ ‖ρ‖ < ‖e z‖ ∧ ‖e z‖ < 1 := by
    intro z
    change (0 < z.im ∧ z.im < -Real.log ‖ρ‖ / (2 * Real.pi)) ↔ _
    rw [norm_e, ← Real.log_lt_iff_lt_exp hρ0, Real.exp_lt_one_iff, lt_div_iff₀ hpi, and_comm]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨by linarith, by nlinarith⟩
    · rintro ⟨h1, h2⟩; exact ⟨by linarith, by nlinarith⟩
  have hSo : IsOpen S := (isOpen_lt continuous_const Complex.continuous_im).inter
    (isOpen_lt Complex.continuous_im continuous_const)
  have hSc : IsPreconnected S := ((convex_halfSpace_im_gt 0).inter (convex_halfSpace_im_lt _)).isPreconnected
  let F : ℂ → ℂ := fun z => (∏ i, pochInf q (b i) / pochInf q (a i)) * seriesAtZero q a b (e z) * jacobiTheta (e z) q
  let H : ℂ → ℂ := fun z => ∑ j, residueConst q a b j * (-(pochInf q q) ^ 3 / jacobiTheta (a j) q) *
    jacobiTheta (a j * e z) q * seriesAtInfinity q a b j (ρ / e z)
  have hF : DifferentiableOn ℂ F S := by
    obtain ⟨C, hC⟩ := coeffAtZero_bound (a := a) hq hb
    refine (((power_series_diff hC).comp differentiable_e.differentiableOn fun z hz => ?_).const_mul _).mul
      (theta_diff hq0 hq differentiable_e e_ne_zero).differentiableOn
    simpa using ((hS z).1 hz).2
  have hH : DifferentiableOn ℂ H S := by
    refine DifferentiableOn.fun_sum fun j _ => ?_
    obtain ⟨C, _, hC⟩ := coeffAtInfinity_bound G j
    refine ((theta_diff hq0 hq (differentiable_e.const_mul (a j)) fun z => mul_ne_zero (G.a0 j) (e_ne_zero z)).differentiableOn.const_mul _).mul
      ((power_series_diff hC).comp (fun z _ => ((differentiable_const ρ).differentiableAt.div (differentiable_e z) (e_ne_zero z)).differentiableWithinAt)
        fun z hz => ?_)
    have := ((hS z).1 hz).1
    simpa [norm_div, div_lt_one (norm_pos_iff.2 (e_ne_zero z))] using this
  obtain ⟨m, hm1, hm2⟩ := exists_between (max_lt hq (hρ.trans h2))
  have hm0 : 0 < m := (lt_max_of_lt_right hρ0).trans hm1
  obtain ⟨z0, hz0⟩ := exists_e (t := (m : ℂ)) (by exact_mod_cast hm0.ne')
  have hz0' : ‖e z0‖ = m := by rw [hz0, norm_ofReal_pos hm0]
  have hEq : F =ᶠ[𝓝 z0] H := by
    have o : IsOpen {z : ℂ | max ‖q‖ ‖ρ‖ < ‖e z‖ ∧ ‖e z‖ < 1} :=
      (isOpen_lt continuous_const differentiable_e.continuous.norm).inter (isOpen_lt differentiable_e.continuous.norm continuous_const)
    filter_upwards [o.mem_nhds ⟨by rw [hz0']; exact hm1, by rw [hz0']; exact hm2⟩] with z hz
    exact connection_annulus G hl hb h0 ((le_max_left _ _).trans_lt hz.1) hz.2 ((le_max_right _ _).trans_lt hz.1)
  have ht : t ≠ 0 := norm_pos_iff.1 (hρ0.trans hρ)
  obtain ⟨z, rfl⟩ := exists_e ht
  exact (hF.analyticOnNhd hSo).eqOn_of_preconnected_of_eventuallyEq (hH.analyticOnNhd hSo) hSc
    ((hS z0).2 ⟨by rw [hz0']; exact (le_max_right _ _).trans_lt hm1, by rw [hz0']; exact hm2⟩) hEq ((hS z).2 ⟨hρ, h2⟩)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
