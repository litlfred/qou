/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral
import QOU.Transcendental.TaylorWoodward.OrthantGaussian
import Mathlib.LinearAlgebra.Determinant
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Constructions.Polish.Basic

set_option autoImplicit false

/-!
# The cone over four vectors of the light cone

For four vectors `P i` with products `G i j` under the form `v₀ v₁ - v₂² - v₃²`, the integral of `t⁻³` over the points
of the half-space whose halfRay is a combination of the `P i` with coefficients in `A` is `2 √(-det G)` times the integral
of `exp (-∑ G i j s_i s_j)` over `A` (`lintegral_simplex`).
-/

namespace MathlibExt.LightCone

open MeasureTheory Set OrthantGaussian
open scoped ENNReal



/-- **the volume of the cone over four vectors** -/
theorem lintegral_simplex {P G : Fin 4 → Fin 4 → ℝ} (U : Unital G) (h : ∀ i j, bil (1 / 2) (P i) (P j) = G i j) (h0 : ∀ i, 0 < P i 0)
    {g : ℝ} (hg : 0 < g) (hd : LinearMap.det (comb G) = -g) {A : Set (Fin 4 → ℝ)} (hA : MeasurableSet A)
    (hc : ∀ v, ∀ u : ℝ, 0 < u → (u • v ∈ A ↔ v ∈ A)) (hp : ∀ s ∈ A, (∀ i, 0 ≤ s i) ∧ s ≠ 0) :
    ∫⁻ x : ℂ × ℝ in {x | 0 < x.2 ∧ halfRay x ∈ comb P '' A}, ENNReal.ofReal ((x.2 ^ 3)⁻¹) =
      ENNReal.ofReal (2 * √g) * ∫⁻ s in A, ENNReal.ofReal (Real.exp (-quad G s)) := by
  have ds : LinearMap.det (comb P) ^ 2 = 4 * g := by linear_combination 4 * det_products h - 4 * hd
  have da : |LinearMap.det (comb P)| = 2 * √g := by
    rw [← Real.sqrt_sq_eq_abs, ds, Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have inj := comb_injective h (by rw [hd]; exact (neg_neg_of_pos hg).ne.isUnit)
  have mI : MeasurableSet (comb P '' A) :=
    hA.image_of_continuousOn_injOn (LinearMap.continuous_of_finiteDimensional (comb P)).continuousOn inj.injOn
  rw [← lintegral_cone mI]
  · have cv := lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hA (f := comb P) (f' := fun _ => LinearMap.toContinuousLinearMap (comb P))
      (fun x _ => (LinearMap.toContinuousLinearMap (comb P)).hasFDerivAt.hasFDerivWithinAt) inj.injOn
      fun v => ENNReal.ofReal (Real.exp (-form v))
    rw [cv, ← lintegral_const_mul']
    · refine lintegral_congr fun s => ?_
      rw [form_comb (by norm_num) h]
      congr 2
    · exact ENNReal.ofReal_ne_top
  · intro v u hu
    constructor
    · rintro ⟨s, hs, e⟩
      refine ⟨u⁻¹ • s, (hc _ _ (inv_pos.2 hu)).2 hs, ?_⟩
      rw [map_smul, e, smul_smul, inv_mul_cancel₀ hu.ne', one_smul]
    · rintro ⟨s, hs, e⟩
      exact ⟨u • s, (hc _ _ hu).2 hs, by rw [map_smul, e]⟩
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨n, z⟩ := hp s hs
    obtain ⟨k, hk⟩ := Function.ne_iff.1 z
    have hk : 0 < s k := lt_of_le_of_ne (n k) (Ne.symm hk)
    refine ⟨?_, ?_⟩
    · rw [comb_apply]
      exact Finset.sum_pos' (fun i _ => mul_nonneg (n i) (h0 i).le) ⟨k, Finset.mem_univ _, mul_pos hk (h0 k)⟩
    · rw [form_comb (by norm_num) h]
      refine lt_of_lt_of_le ?_ (le_quad U n)
      exact Finset.sum_pos' (fun i _ => sq_nonneg _) ⟨k, Finset.mem_univ _, by positivity⟩

end MathlibExt.LightCone
