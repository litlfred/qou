import QOU.Transcendental.MathlibExt.RealPointsTrace.FormTraceBlockHom

/-!
# Traces on products of algebras of operators, step 21 of 24: `toRealPoints_eq_blockHom`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.toRealPoints_eq_blockHom`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

omit [Fintype ι] in
/-- **The image of a block sum of automorphisms** is the block sum of the images. -/
theorem toRealPoints_eq_blockHom [DecidableEq κ] [DecidableEq κ₁] [DecidableEq κ₂] {R : Type}
    [CommRing R] (φ : ∀ i, R →+* 𝕜 i) (e : κ₁ ⊕ κ₂ ≃ κ) {g : ((κ → R) →ₗ[R] κ → R)ˣ}
    {g₁ : ((κ₁ → R) →ₗ[R] κ₁ → R)ˣ} {g₂ : ((κ₂ → R) →ₗ[R] κ₂ → R)ˣ}
    (h : ∀ v w, g.val (blockVec e v w) = blockVec e (g₁.val v) (g₂.val w)) :
    (toRealPoints φ g : RealPoints 𝕜 κ) =
      blockHom e (toRealPoints φ g₁, toRealPoints φ g₂) := funext fun i => by
  have hv (v : κ₁ → R) (w : κ₂ → R) :
      vec φ i (blockVec e v w) = blockEquiv e (vec φ i v, vec φ i w) := PiLp.ext fun k => by
    obtain ⟨k | k, rfl⟩ := e.surjective k <;> simp [vec, blockEquiv]
  have h₁ (u : κ → R) : op ((toRealPoints φ g : RealPoints 𝕜 κ) i) (vec φ i u) =
      op (blockHom e ((toRealPoints φ g₁ : RealPoints 𝕜 κ₁), (toRealPoints φ g₂ : RealPoints 𝕜 κ₂)) i)
        (vec φ i u) := by
    rw [← blockVec_comp e u]
    refine (extend_vec φ i g.val _).trans ?_
    rw [h, hv, hv]
    refine Eq.trans ?_ (conjOp_apply e (pairOp ((toRealPoints φ g₁ : RealPoints 𝕜 κ₁) i)
      ((toRealPoints φ g₂ : RealPoints 𝕜 κ₂) i)) _).symm
    refine congrArg (blockEquiv e) (Prod.ext ?_ ?_)
    · exact (extend_vec φ i g₁.val _).symm
    · exact (extend_vec φ i g₂.val _).symm
  refine ContinuousLinearMap.coe_injective ((EuclideanSpace.basisFun κ (𝕜 i)).toBasis.ext fun k => ?_)
  rw [← vec_single φ i k]
  exact h₁ _

end Blocks

end MathlibExt.GeneralLinear
