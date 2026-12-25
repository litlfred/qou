import QOU.Transcendental.MathlibExt.HermitianGrowth.MemBoundedEndIff

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 4 of 11: `convex_bounded_end`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.convex_bounded_end`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

section Convex

variable {𝕜 : Type*} {V : Type} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [FiniteDimensional 𝕜 V] [CompleteSpace V]

variable [NormedAlgebra ℝ (V →L[𝕜] V)] [IsScalarTower ℝ 𝕜 (V →L[𝕜] V)] [StarModule ℝ (V →L[𝕜] V)]

theorem convex_bounded_end (r : ℝ) : Convex ℝ (bounded (V →L[𝕜] V) r) := by
  rcases lt_or_ge r 0 with hr | hr
  · intro x ⟨g, _, hg⟩
    exact absurd ((norm_nonneg _).trans hg) (not_le.2 hr)
  · intro x hx y hy a b ha hb hab
    rw [mem_bounded_end_iff hr] at hx hy ⊢
    intro v
    have h : ((a • x + b • y : Herm (V →L[𝕜] V)) : V →L[𝕜] V) v =
        (a : 𝕜) • (x : V →L[𝕜] V) v + (b : 𝕜) • (y : V →L[𝕜] V) v := by
      change (a • (x : V →L[𝕜] V) + b • (y : V →L[𝕜] V)) v = _
      rw [← algebraMap_smul 𝕜 a (x : V →L[𝕜] V), ← algebraMap_smul 𝕜 b (y : V →L[𝕜] V)]
      rfl
    rw [h, inner_add_left, inner_smul_left, inner_smul_left, RCLike.conj_ofReal, RCLike.conj_ofReal,
      map_add, RCLike.re_ofReal_mul, RCLike.re_ofReal_mul]
    have h₁ := mul_le_mul_of_nonneg_left (hx v) ha
    have h₂ := mul_le_mul_of_nonneg_left (hy v) hb
    have h₃ : ‖v‖ ^ 2 = a * ‖v‖ ^ 2 + b * ‖v‖ ^ 2 := by rw [← add_mul, hab, one_mul]
    rw [h₃]
    linarith

end Convex

end MathlibExt.HermitianSquares
