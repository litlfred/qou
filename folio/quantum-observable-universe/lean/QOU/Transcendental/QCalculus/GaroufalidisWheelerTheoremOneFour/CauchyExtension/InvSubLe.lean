/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CauchyExtension.IsBoundedExtCauchy

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inv_sub_le`

A bounded analytic extension across the real points of a disc is given by Cauchy's integral, so it depends continuously and analytically on the parameters.

Archimedean step: T3 `inv_sub_le`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] {G g : E → ℂ → ℂ} {τ₀ : ℂ} {d M : ℝ}

theorem inv_sub_le {s t : ℂ} (hs : s ∈ sphere τ₀ d) {η : ℝ} (hη : 0 < η) (ht : dist t τ₀ ≤ d - η) :
    s - t ≠ 0 ∧ ‖(s - t)⁻¹‖ ≤ η⁻¹ := by
  have : η ≤ ‖s - t‖ := by
    rw [← dist_eq_norm]
    have := dist_triangle s t τ₀
    rw [mem_sphere.1 hs] at this; linarith
  refine ⟨norm_pos_iff.1 (hη.trans_le this), ?_⟩
  rw [norm_inv]; gcongr

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
