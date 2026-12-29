/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.ProfSolve

set_option autoImplicit false

/-!
# The value at a turning point: `wronskian_const`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

/-- the Wronskian from the connection coefficients -/
theorem wronskian_const {S S' : ℝ → ℂ} (d0 : ∀ x, HasDerivAt S (S' x) x) (d1 : ∀ x : ℝ, HasDerivAt S' (-x * S x) x) {α : ℂ}
    (hα : Tendsto (con₁ S S') atTop (𝓝 α)) (hβ : Tendsto (con₂ S S') atTop (𝓝 0)) (x : ℝ) :
    S' x * conj (S x) - conj (S' x) * S x = -(2 * I) * (α * conj α) := by
  have cj : ∀ {f : ℝ → ℂ} {z : ℂ}, Tendsto f atTop (𝓝 z) → Tendsto (fun i => conj (f i)) atTop (𝓝 (conj z)) := fun h => (continuous_conj.tendsto _).comp h
  have dc : ∀ {f : ℝ → ℂ} {z : ℂ} {y : ℝ}, HasDerivAt f z y → HasDerivAt (fun x => conj (f x)) (conj z) y := fun h => by
    simpa [Function.comp_def] using (conjCLE.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt _ h)
  have D : ∀ y, HasDerivAt (fun x => S' x * conj (S x) - conj (S' x) * S x) 0 y := fun y => by
    refine (((d1 y).mul (dc (d0 y))).sub ((dc (d1 y)).mul (d0 y))).congr_deriv ?_
    simp only [map_mul, map_neg, conj_ofReal]; ring
  have cst : ∀ y, S' y * conj (S y) - conj (S' y) * S y = S' x * conj (S x) - conj (S' x) * S x := fun y =>
    is_const_of_deriv_eq_zero (fun y => (D y).differentiableAt) (fun y => (D y).deriv) y x
  have L := ((hα.mul (cj hα)).sub (hβ.mul (cj hβ))).const_mul (-(2 * I))
  rw [map_zero, mul_zero, sub_zero] at L
  refine tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) L
  filter_upwards [eventually_gt_atTop 0] with Z hZ
  rw [← cst Z]
  obtain ⟨h1, h2⟩ := prof_solve S S' hZ
  have h := prof_wr hZ
  rw [h1, h2]
  simp only [map_sub, map_mul, conj_conj]
  linear_combination -(con₁ S S' Z * conj (con₁ S S' Z) - con₂ S S' Z * conj (con₂ S S' Z)) * h

end

end QOU.TaylorWoodward.TurningPoint
