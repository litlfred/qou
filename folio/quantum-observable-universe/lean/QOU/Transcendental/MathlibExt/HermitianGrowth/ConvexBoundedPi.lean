import QOU.Transcendental.MathlibExt.HermitianGrowth.ConvexBoundedEnd

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 5 of 11: `convex_bounded_pi`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.convex_bounded_pi`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

section Convex

variable {𝕜 : Type*} {V : Type} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [FiniteDimensional 𝕜 V] [CompleteSpace V]

variable [NormedAlgebra ℝ (V →L[𝕜] V)] [IsScalarTower ℝ 𝕜 (V →L[𝕜] V)] [StarModule ℝ (V →L[𝕜] V)]

theorem convex_bounded_pi {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, NormedRing (A i)]
    [∀ i, NormedAlgebra ℝ (A i)] [∀ i, StarRing (A i)] [∀ i, StarModule ℝ (A i)] {r : ℝ}
    (hr : 0 ≤ r) (h : ∀ i, Convex ℝ (bounded (A i) r)) : Convex ℝ (bounded (∀ i, A i) r) := by
  rintro x ⟨g, hg, hgr⟩ y ⟨g', hg', hgr'⟩ a b ha hb hab
  have hs (z : Herm (∀ i, A i)) (i : ι) : IsSelfAdjoint ((z : ∀ i, A i) i) := congrFun z.2 i
  have h₁ (i : ι) := h i (x := ⟨(x : ∀ i, A i) i, hs x i⟩)
    ⟨MulEquiv.piUnits g i, congrFun hg i, (norm_le_pi_norm _ i).trans hgr⟩
    (y := ⟨(y : ∀ i, A i) i, hs y i⟩)
    ⟨MulEquiv.piUnits g' i, congrFun hg' i, (norm_le_pi_norm _ i).trans hgr'⟩ ha hb hab
  choose u hu hur using h₁
  exact ⟨MulEquiv.piUnits.symm u, funext hu, (pi_norm_le_iff_of_nonneg hr).2 hur⟩

end Convex

end MathlibExt.HermitianSquares
