import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The set where a complex polynomial is not zero is path connected

Let `f` be a complex function on a topological complex vector space that is a polynomial on each
complex line. If `f` is not zero at some point, then the set `f ≠ 0` is path connected
(`isPathConnected_ne_zero`). On the complex line through two points of the set, `f` has finitely
many zeros, and the complement of a finite set in a plane is path connected.

Archimedean step: T3 `isPathConnected_ne_zero`
-/

open Polynomial

/-- **The set where a complex polynomial is not zero is path connected.** -/
theorem isPathConnected_ne_zero {E : Type*} [AddCommGroup E] [Module ℂ E] [TopologicalSpace E]
    [ContinuousAdd E] [ContinuousSMul ℂ E] {f : E → ℂ}
    (hf : ∀ u v : E, ∃ p : ℂ[X], ∀ s : ℂ, f (u + s • v) = p.eval s) (h : ∃ u, f u ≠ 0) :
    IsPathConnected {u | f u ≠ 0} := by
  refine isPathConnected_iff.mpr ⟨h, fun u hu v hv => ?_⟩
  obtain ⟨p, hp⟩ := hf u (v - u)
  have h0 : p.eval 0 ≠ 0 := by rw [← hp, zero_smul, add_zero]; exact hu
  have h1 : p.eval 1 ≠ 0 := by rw [← hp, one_smul, add_sub_cancel]; exact hv
  have hne : p ≠ 0 := fun h => h0 (by rw [h, eval_zero])
  have hc : IsPathConnected {s : ℂ | p.IsRoot s}ᶜ :=
    (finite_setOf_isRoot hne).countable.isPathConnected_compl_of_one_lt_rank
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
  obtain ⟨γ, hγ⟩ := hc.joinedIn 0 h0 1 h1
  have hl : Continuous fun s : ℂ => u + s • (v - u) :=
    continuous_const.add (continuous_id.smul continuous_const)
  refine ⟨(γ.map hl).cast (by simp) (by simp), fun t => ?_⟩
  change f (u + γ t • (v - u)) ≠ 0
  rw [hp]
  exact hγ t
