import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
# Frames with their invariant functions

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

A `FrameSystem` is a parallelism `E : N → L(𝔞, N)` on an open set `𝓕` together with a set `I` of
smooth functions. In the application `N` is the space of linear frames of a space with a
transitive set of local automorphisms, and `I` is the set of all functions that are invariant under
the local automorphisms. The algebra of a point `u` is the space `stab E I u` of the `ξ` for which
the field `E ξ` kills all functions of `I` at `u`.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.stab_eq`
-/

namespace MathlibExt.InvariantFrames

open scoped ContDiff

variable {N 𝔞 : Type*} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞]

/-- The components of the bracket of the fields `E ξ` and `E η` at `u`. -/
noncomputable def structureFn (E : N → 𝔞 →L[ℝ] N) (u : N) (ξ η : 𝔞) : 𝔞 :=
  (E u).inverse (fderiv ℝ E u (E u ξ) η - fderiv ℝ E u (E u η) ξ)

/-- The directions in which the fields `E ξ` kill all functions of `I` at `u`. -/
def stab (E : N → 𝔞 →L[ℝ] N) (I : Set (N → ℝ)) (u : N) : Submodule ℝ 𝔞 where
  carrier := {ξ | ∀ φ ∈ I, fderiv ℝ φ u (E u ξ) = 0}
  zero_mem' φ _ := by simp
  add_mem' h h' φ hφ := by rw [map_add, map_add, h φ hφ, h' φ hφ, add_zero]
  smul_mem' c ξ h φ hφ := by rw [map_smul, map_smul, h φ hφ, smul_zero]

/-- A parallelism on `𝓕` with a set of smooth functions that is closed under the derivatives along
the parallelism, contains the structure functions, and has differentials of constant rank. -/
structure FrameSystem (E : N → 𝔞 →L[ℝ] N) (𝓕 : Set N) (I : Set (N → ℝ)) : Prop where
  isOpen : IsOpen 𝓕
  frame : ContDiffOn ℝ ∞ E 𝓕
  inv : ∀ u ∈ 𝓕, (E u).IsInvertible
  smooth : ∀ φ ∈ I, ContDiffOn ℝ ∞ φ 𝓕
  deriv : ∀ φ ∈ I, ∀ ξ, (fun u => fderiv ℝ φ u (E u ξ)) ∈ I
  bracket : ∀ (l : 𝔞 →L[ℝ] ℝ) (ξ η : 𝔞), (fun u => l (structureFn E u ξ η)) ∈ I
  rank : ∀ u ∈ 𝓕, ∀ u' ∈ 𝓕, Module.finrank ℝ (stab E I u) = Module.finrank ℝ (stab E I u')

variable {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **Points with the same invariants have the same algebra.** -/
theorem FrameSystem.stab_eq (S : FrameSystem E 𝓕 I) {u u' : N} (h : ∀ φ ∈ I, φ u = φ u') :
    stab E I u = stab E I u' := by
  ext ξ
  exact forall₂_congr fun φ hφ => by rw [← h _ (S.deriv φ hφ ξ)]

end MathlibExt.InvariantFrames
