import QOU.Transcendental.HyperbolicVolume.Straightening.PushBVertex

set_option autoImplicit false

/-!
# Straightening of singular simplices: `comb_pushB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `comb_pushB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

theorem comb_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (v : κ → H3) (f : Bary ι) :
    comb (v ∘ θ) f = comb v (pushB θ f) := by
  symm
  unfold comb
  change ∑ k, ((∑ j ∈ Finset.univ.filter (θ · = k), f.1 j : ℝ≥0) : ℝ) • hypVec (v k)
    = ∑ j, ((f.1 j : ℝ≥0) : ℝ) • hypVec (v (θ j))
  simp only [NNReal.coe_sum, Finset.sum_smul, Finset.sum_filter]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_eq_single (θ j) (fun k _ hk => by simp [Ne.symm hk]) (by simp)]
  simp

end Straight
end QOU.HyperbolicVolume
