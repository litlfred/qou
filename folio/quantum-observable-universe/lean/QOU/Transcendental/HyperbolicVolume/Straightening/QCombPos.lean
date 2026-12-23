import QOU.Transcendental.HyperbolicVolume.Straightening.CausalComb

set_option autoImplicit false

/-!
# Straightening of singular simplices: `Q_comb_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `Q_comb_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]

theorem Q_comb_pos (v : ι → H3) (f : Bary ι) : 0 < Q (comb v f) := by
  obtain ⟨k, hk⟩ : ∃ k, 0 < ((f k : ℝ≥0) : ℝ) := by
    by_contra h; push_neg at h
    have h1 : ∑ i, f i = 1 := f.2
    have : ∑ i, ((f i : ℝ≥0) : ℝ) ≤ 0 := Finset.sum_nonpos fun i _ => h i
    have h2 : (∑ i, ((f i : ℝ≥0) : ℝ)) = 1 := by exact_mod_cast h1
    linarith
  have := Q_fsum_ge (fun i => ((f i : ℝ≥0) : ℝ) • hypVec (v i))
    (fun i => (causal_hyp (v i)).smul (f i).2) k
  rw [Q_smul, Q_hyp, mul_one] at this
  exact lt_of_lt_of_le (by positivity) this

end Straight
end QOU.HyperbolicVolume
