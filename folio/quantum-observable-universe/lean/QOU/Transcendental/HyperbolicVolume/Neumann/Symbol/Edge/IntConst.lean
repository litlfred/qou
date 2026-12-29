import Mathlib.Topology.Instances.Int
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# A continuous logarithm of `1` is constant

Archimedean step: T1 exists_int_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

/-- **A continuous function with `exp (2 f) = 1`** on a connected set is a constant integer multiple of `πi`. -/
theorem exists_int_const {X : Type*} [TopologicalSpace X] {S : Set X} (hS : IsPreconnected S) {f : X → ℂ} (hf : ContinuousOn f S)
    (h : ∀ x ∈ S, Complex.exp (2 * f x) = 1) : ∃ n : ℤ, ∀ x ∈ S, f x = n * (Real.pi * Complex.I) := by
  have hpi : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  have h1 : ∀ x ∈ S, ∃ n : ℤ, f x = n * (Real.pi * Complex.I) := fun x hx => by
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 (h x hx)
    exact ⟨n, by linear_combination hn / 2⟩
  let g : X → ℝ := fun x => (f x).im / Real.pi
  have hg : ContinuousOn g S := (Complex.continuous_im.comp_continuousOn hf).div_const _
  have hgn : ∀ {x} {n : ℤ}, f x = n * (Real.pi * Complex.I) → g x = n := fun {x n} e => by
    simp only [g, e]
    simp [Real.pi_ne_zero]
  have : DiscreteTopology (range ((↑) : ℤ → ℝ)) := (Int.isClosedEmbedding_coe_real.isEmbedding.toHomeomorph).symm.isEmbedding.discreteTopology
  obtain ⟨y, ⟨n, rfl⟩, hy⟩ := hS.eqOn_const_of_mapsTo ⟨this⟩ hg (fun x hx => by
    obtain ⟨n, hn⟩ := h1 x hx
    exact ⟨n, (hgn hn).symm⟩) (range_nonempty ((↑) : ℤ → ℝ))
  refine ⟨n, fun x hx => ?_⟩
  obtain ⟨m, hm⟩ := h1 x hx
  have h2 : (m : ℝ) = n := (hgn hm).symm.trans (hy hx)
  rw [hm, Int.cast_injective h2]

end QOU.HyperbolicVolume.Neumann
