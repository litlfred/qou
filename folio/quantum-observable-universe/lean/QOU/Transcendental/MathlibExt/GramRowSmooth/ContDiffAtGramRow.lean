import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Topology.Algebra.Module.Star
import MathlibExt.GramRowExtend

/-!
# The Gram–Schmidt recursion depends smoothly on the products, step 1 of 2: `contDiffAt_gramRow`

The overview is in `QOU.Transcendental.MathlibExt.GramRowSmooth`.

Archimedean step: T3 `GramCoordinates.contDiffAt_gramRow`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped ContDiff

variable {A : Type*} [NormedCommRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

/-- The recursion for the products of Gram–Schmidt vectors is smooth where the diagonal terms are
units. -/
theorem contDiffAt_gramRow [CompleteSpace A] {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {y : V → ℕ → ℕ → A} {x : V} (hy : ∀ k l, ContDiffAt ℝ ∞ (fun z => y z k l) x) (i j : ℕ)
    (h : ∀ k < i, IsUnit (gramRow (y x) k k)) :
    ContDiffAt ℝ ∞ (fun z => gramRow (y z) i j) x := by
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    have h₁ (k : Fin i) (j : ℕ) : ContDiffAt ℝ ∞ (fun z => gramRow (y z) k j) x :=
      ih k k.2 j fun m hm => h m (hm.trans k.2)
    have h₂ : (fun z => gramRow (y z) i j) = fun z => y z i j - ∑ k : Fin i,
        star (Ring.inverse (gramRow (y z) k k) * gramRow (y z) k i) * gramRow (y z) k j := by
      funext z
      rw [gramRow]
    rw [h₂]
    refine ContDiffAt.sub (hy i j) (ContDiffAt.sum fun k _ => ContDiffAt.mul ?_ (h₁ k j))
    obtain ⟨u, hu⟩ := h k k.2
    have h₃ : ContDiffAt ℝ ∞ Ring.inverse (gramRow (y x) k k) := hu ▸ contDiffAt_ringInverse ℝ u
    have h₄ : ContDiffAt ℝ ∞ (fun z => Ring.inverse (gramRow (y z) k k)) x :=
      ContDiffAt.comp (g := Ring.inverse) x h₃ (h₁ k k)
    exact (starL' ℝ : A ≃L[ℝ] A).contDiff.contDiffAt.comp x (h₄.mul (h₁ k i))

end MathlibExt.GramCoordinates
