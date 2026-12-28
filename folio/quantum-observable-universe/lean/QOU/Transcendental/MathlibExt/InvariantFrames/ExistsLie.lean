import Mathlib.Algebra.Lie.Basic
import QOU.Transcendental.MathlibExt.InvariantFrames.Closed
import QOU.Transcendental.MathlibExt.InvariantFrames.Jacobi

/-!
# The Lie algebra of a frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.FrameSystem.exists_lie`
-/

namespace MathlibExt.InvariantFrames

universe u v

variable {N : Type u} {𝔞 : Type v} [NormedAddCommGroup N] [NormedSpace ℝ N] [NormedAddCommGroup 𝔞]
  [NormedSpace ℝ 𝔞] {E : N → 𝔞 →L[ℝ] N} {𝓕 : Set N} {I : Set (N → ℝ)}

/-- **The algebra of a frame is a Lie algebra**, with the structure functions as bracket. -/
theorem FrameSystem.exists_lie [FiniteDimensional ℝ 𝔞] (S : FrameSystem E 𝓕 I) {u : N}
    (hu : u ∈ 𝓕) : ∃ (𝔤 : Type v) (_ : LieRing 𝔤) (_ : LieAlgebra ℝ 𝔤) (_ : FiniteDimensional ℝ 𝔤)
      (j : 𝔤 →ₗ[ℝ] 𝔞), Function.Injective j ∧ LinearMap.range j = stab E I u ∧
        ∀ a b, j ⁅a, b⁆ = structureFn E u (j a) (j b) := by
  have h1 (ξ η ζ : 𝔞) : structureFn E u (ξ + η) ζ = structureFn E u ξ ζ + structureFn E u η ζ := by
    simp only [structureFn, map_add, ContinuousLinearMap.add_apply, map_sub]
    abel
  have h2 (ξ η : 𝔞) : structureFn E u ξ η = -structureFn E u η ξ := by
    simp only [structureFn, ← map_neg]
    congr 1; abel
  have h3 (ξ η ζ : 𝔞) : structureFn E u ξ (η + ζ) = structureFn E u ξ η + structureFn E u ξ ζ := by
    rw [h2, h1, h2 η, h2 ζ, neg_add, neg_neg, neg_neg]
  have h4 (c : ℝ) (ξ η : 𝔞) : structureFn E u ξ (c • η) = c • structureFn E u ξ η := by
    simp only [structureFn, map_smul, ContinuousLinearMap.smul_apply, ← smul_sub]
  have h5 (ξ : 𝔞) : structureFn E u ξ ξ = 0 := by simp [structureFn]
  let lr : LieRing (stab E I u) :=
    { (inferInstance : AddCommGroup (stab E I u)) with
      bracket := fun a b => ⟨structureFn E u a b, S.structureFn_mem hu a.2 b.2⟩
      add_lie := fun a b c => Subtype.ext (h1 a b c)
      lie_add := fun a b c => Subtype.ext (h3 a b c)
      lie_self := fun a => Subtype.ext (h5 a)
      leibniz_lie := fun a b c => Subtype.ext (by
        have h := S.jacobi hu a.2 b.2 c.2
        change structureFn E u a (structureFn E u b c) =
          structureFn E u (structureFn E u a b) c + structureFn E u b (structureFn E u a c)
        have h6 : structureFn E u b (structureFn E u a c) =
            -structureFn E u b (structureFn E u c a) := by
          rw [h2 (a : 𝔞) c, ← neg_one_smul ℝ, h4, neg_one_smul]
        rw [h2 (structureFn E u a b), h6]
        linear_combination (norm := module) h) }
  let la : LieAlgebra ℝ (stab E I u) :=
    { (inferInstance : Module ℝ (stab E I u)) with
      lie_smul := fun c a b => Subtype.ext (h4 c a b) }
  exact ⟨stab E I u, lr, la, (inferInstance : FiniteDimensional ℝ (stab E I u)),
    (stab E I u).subtype, Subtype.val_injective, Submodule.range_subtype _, fun _ _ => rfl⟩

end MathlibExt.InvariantFrames
