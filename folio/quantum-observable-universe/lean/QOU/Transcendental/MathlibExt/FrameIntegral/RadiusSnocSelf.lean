import QOU.Transcendental.MathlibExt.FrameIntegral.OrthonormalUnitVec

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 14 of 19: `radius_snoc_self`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.radius_snoc_self`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

variable {w}

variable {c : ℝ}

theorem radius_snoc_self (hw : ∀ i < k, 0 < radius w i) :
    radius (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n)) k =
      ‖x - ∑ i, ⟪unitVec w i, x⟫_𝕜 • unitVec w i‖ := by
  refine congrArg norm ?_
  have h₁ : ∑ i, ⟪unitVec w i, x⟫_𝕜 • unitVec w i =
      ∑ i : Fin k, coef (gs (extend w) i) (WithLp.ofLp x) • gsVec w i := by
    refine Finset.sum_congr rfl fun i _ => ?_
    have hi := (hw i i.2).ne'
    rw [inner_unitVec x (hw i i.2), unitVec, smul_smul, mul_right_comm, ← RCLike.ofReal_mul]
    change ((radius w i * (radius w i)⁻¹ : ℝ) * _ : 𝕜) • _ = _
    rw [mul_inv_cancel₀ hi, RCLike.ofReal_one, one_mul]
  rw [h₁, gsVec, gs, extend_snoc_self]
  have h₂ : ∑ i : Fin k, coef (gs (extend (Fin.snoc w x : Fin (k + 1) → _)) i) (WithLp.ofLp x) •
      gs (extend (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n))) i =
        ∑ i : Fin k, coef (gs (extend w) i) (WithLp.ofLp x) • gs (extend w) i :=
    Finset.sum_congr rfl fun i _ => by rw [gs_snoc_of_lt w x i.2]
  rw [h₂, WithLp.toLp_sub]
  exact congrArg (x - ·) (_root_.map_sum (WithLp.linearEquiv 2 𝕜 (Fin n → 𝕜)).symm
    (fun i : Fin k => coef (gs (extend w) i) (WithLp.ofLp x) • gs (extend w) i) Finset.univ)

end Snoc

end MathlibExt.FrameIntegral
