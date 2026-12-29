import QOU.Transcendental.MathlibExt.RealPointsTrace.StarEqOfInner

/-!
# Traces on products of algebras of operators, step 3 of 24: `inner_blockEquiv`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.inner_blockEquiv`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The vectors in `𝕜^κ` as pairs of vectors. -/
noncomputable def blockEquiv (e : κ₁ ⊕ κ₂ ≃ κ) :
    (EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂) ≃ₗ[𝕜] EuclideanSpace 𝕜 κ where
  toFun x := WithLp.toLp 2 (blockVec e x.1 x.2)
  invFun u := (WithLp.toLp 2 fun i => u (e (.inl i)), WithLp.toLp 2 fun i => u (e (.inr i)))
  map_add' x y := PiLp.ext fun k => by
    obtain ⟨k | k, rfl⟩ := e.surjective k <;> simp
  map_smul' c x := PiLp.ext fun k => by
    obtain ⟨k | k, rfl⟩ := e.surjective k <;> simp
  left_inv x := Prod.ext (PiLp.ext fun i => by simp) (PiLp.ext fun i => by simp)
  right_inv u := PiLp.ext fun k => by
    obtain ⟨k | k, rfl⟩ := e.surjective k <;> simp

theorem inner_blockEquiv (e : κ₁ ⊕ κ₂ ≃ κ) (x y : EuclideanSpace 𝕜 κ₁ × EuclideanSpace 𝕜 κ₂) :
    inner 𝕜 (blockEquiv e x) (blockEquiv e y) = inner 𝕜 x.1 y.1 + inner 𝕜 x.2 y.2 := by
  rw [PiLp.inner_apply, PiLp.inner_apply, PiLp.inner_apply, ← e.sum_comp, Fintype.sum_sum_type]
  simp [blockEquiv]

end Operators

end MathlibExt.GeneralLinear
