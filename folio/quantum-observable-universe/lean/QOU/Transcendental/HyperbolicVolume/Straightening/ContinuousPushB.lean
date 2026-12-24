import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousSmulH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_pushB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_pushB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-! ### Straightening -/

/-- The topological simplex on the vertex set `ι`: barycentric weights summing to `1`.
For `x : SimplexCategory` this is `Bary ι` with `ι = ι`, by definition. -/
def Bary (ι : Type*) [Fintype ι] : Set (ι → ℝ≥0) := {f | ∑ i, f i = 1}

instance {ι : Type*} [Fintype ι] : CoeFun (Bary ι) (fun _ => ι → ℝ≥0) := ⟨fun f => f.1⟩

/-- The map of simplices induced by a map of vertex sets (for a morphism of `SimplexCategory`
this is `toTopMap`, by definition). -/
noncomputable def pushB {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (θ : ι → κ) (f : Bary ι) : Bary κ :=
  ⟨fun k => ∑ j ∈ Finset.univ.filter (θ · = k), f j, by
    show ∑ k, ∑ j ∈ Finset.univ.filter (θ · = k), f j = 1
    exact (Finset.sum_fiberwise Finset.univ θ _).trans f.2⟩

theorem continuous_pushB {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (θ : ι → κ) :
    Continuous (pushB θ) := by
  refine Continuous.subtype_mk (continuous_pi fun k => ?_) _
  exact continuous_finset_sum _ (fun j _ => (continuous_apply _).comp continuous_subtype_val)

end QOU.HyperbolicVolume
