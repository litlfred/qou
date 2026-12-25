import QOU.Transcendental.HyperbolicVolume.Straightening.StrHomotopySmulH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `range_str_subset`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `range_str_subset`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-! ### The volume of a straight 3-simplex -/

/-- A straight 3-simplex lies in the geodesic simplex on its vertices. -/
theorem range_str_subset (σ : C(Bary (Fin 4), H3)) :
    range (str σ) ⊆ geodSimplex (Sum.inl ∘ verts σ) := by
  rintro _ ⟨f, rfl⟩
  have hc := (pos_of_Q_pos (causal_comb (verts σ) f) (Q_comb_pos _ f)).2
  refine ⟨fun i => ((comb (verts σ) f).2.2)⁻¹ * (((f i : ℝ≥0) : ℝ) * (verts σ i).t⁻¹),
    fun i => ?_, ?_⟩
  · have := (verts σ i).pos
    have := (f i).2
    positivity
  · rw [str_apply, straight, liftH_rayPt]
    conv_lhs => rw [comb, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp_apply, lift]
    rw [hypVec, smul_smul, smul_smul, mul_assoc]; rfl

end QOU.HyperbolicVolume
