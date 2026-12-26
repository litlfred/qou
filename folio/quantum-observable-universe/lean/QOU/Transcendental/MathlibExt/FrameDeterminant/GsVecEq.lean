import QOU.Transcendental.MathlibExt.FrameDeterminant.CoefGs

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 2 of 9: `gsVec_eq`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.gsVec_eq`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

/-- The Gram–Schmidt vectors are those of Mathlib. -/
theorem gsVec_eq (v : Fin k → EuclideanSpace 𝕜 (Fin n)) (i : Fin k) :
    gsVec v i = gramSchmidt 𝕜 v i := by
  induction i using WellFoundedLT.induction with
  | _ i ih =>
    have h₁ : extend v i = WithLp.ofLp (v i) := dif_pos i.2
    have h₂ : gsVec v i = v i - ∑ m : Fin (i : ℕ),
        coef (gs (extend v) m) (WithLp.ofLp (v i)) • gsVec v m := by
      rw [gsVec, gs, h₁, WithLp.toLp_sub]
      exact congrArg (v i - ·) (map_sum (WithLp.linearEquiv 2 𝕜 (Fin n → 𝕜)).symm
        (fun m : Fin (i : ℕ) => coef (gs (extend v) m) (WithLp.ofLp (v i)) • gs (extend v) m)
          Finset.univ)
    rw [h₂, gramSchmidt_def]
    refine congrArg (v i - ·) (Finset.sum_bij (fun m _ => (⟨m, m.2.trans i.2⟩ : Fin k)) ?_ ?_ ?_ ?_)
    · exact fun m _ => Finset.mem_Iio.2 m.2
    · exact fun m _ m' _ h => Fin.ext (Fin.mk.inj h)
    · exact fun m hm => ⟨⟨m, Fin.lt_def.1 (Finset.mem_Iio.1 hm)⟩, Finset.mem_univ _, rfl⟩
    · intro m _
      rw [Submodule.starProjection_singleton, ← ih ⟨m, m.2.trans i.2⟩ m.2, coef_gs]

end MathlibExt.FrameIntegral
