import QOU.Transcendental.HyperbolicVolume.Straightening.StrStr

set_option autoImplicit false

/-!
# Straightening of singular simplices: `pushB_vertex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `pushB_vertex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

theorem pushB_vertex {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ) (i : ι) :
    pushB θ (vertex i) = vertex (θ i) := by
  apply Subtype.ext; funext j
  change ∑ k ∈ Finset.univ.filter (θ · = j), (Pi.single i (1 : ℝ≥0) : ι → ℝ≥0) k = (Pi.single (θ i) (1 : ℝ≥0) : κ → ℝ≥0) j
  rw [Finset.sum_filter]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [Pi.single_apply, hk]) (by simp)]
  by_cases h : θ i = j
  · subst h; simp
  · simp [h, Pi.single_apply, Ne.symm h]

end Straight
end QOU.HyperbolicVolume
