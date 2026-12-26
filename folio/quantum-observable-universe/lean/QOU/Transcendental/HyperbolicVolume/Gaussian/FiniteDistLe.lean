import QOU.Core.HyperbolicVolume.GaussianHoroballs
import QOU.Transcendental.HyperbolicVolume.Gaussian.PtSmul

/-!
# `SL₂(ℤ[i])` is discrete

Only finitely many elements of `SL₂(ℤ[i])` move `(0, 1)` by at most a given distance.

**Why.** Twice the hyperbolic cosine of the distance from `(0, 1)` to its image under a matrix is the
sum of the squares of the absolute values of the entries.

Archimedean step: T3 `finite_dist_le`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex QOU.FluidDynamics

/-- **`SL₂(ℤ[i])` is discrete.** -/
theorem finite_dist_le (r : ℝ) : {g : SLtwo GaussianInt |
    dist (⟨0, 1, one_pos⟩ : H3) (smulH (toSL g) ⟨0, 1, one_pos⟩) ≤ r}.Finite := by
  have key : ∀ g : SL2, 2 * Real.cosh (dist (⟨0, 1, one_pos⟩ : H3) (smulH g ⟨0, 1, one_pos⟩))
      = normSq (e00 (ent g)) + normSq (e01 (ent g)) + normSq (e10 (ent g)) + normSq (e11 (ent g)) := by
    intro g
    let o : H3 := ⟨0, 1, one_pos⟩
    obtain ⟨s, hs, h⟩ := liftH_smulH g o
    have h1 := t_smulH g o hs h
    have h2 : (1 : ℝ) = s * (A11 (ent g) (liftH o)).re := congrArg (fun X => X.2.2) h
    have h3 : ‖(smulH g o).z‖ ^ 2 + (smulH g o).t ^ 2 = s * (A00 (ent g) (liftH o)).re :=
      congrArg (fun X => X.1) h
    have h4 : (A11 (ent g) (liftH o)).re = normSq (e10 (ent g)) + normSq (e11 (ent g)) := by
      simp [A11, liftH, o, normSq_apply]
    have h5 : (A00 (ent g) (liftH o)).re = normSq (e00 (ent g)) + normSq (e01 (ent g)) := by
      simp [A00, liftH, o, normSq_apply]
    have h6 : (smulH g o).t = s := h1.trans (mul_one s)
    rw [h4] at h2
    rw [h5] at h3
    show 2 * Real.cosh (dist o (smulH g o)) = _
    rw [H3.cosh_dist]
    simp only [o] at h3 h6 ⊢
    rw [h6] at h3 ⊢
    rw [zero_sub, norm_neg]
    field_simp
    nlinarith
  have hf := finite_normSq_le (2 * Real.cosh r)
  refine Set.Finite.of_finite_image (f := fun g : SLtwo GaussianInt =>
    ((e00 (ent g), e01 (ent g)), (e10 (ent g), e11 (ent g))))
    (((hf.prod hf).prod (hf.prod hf)).subset ?_) ?_
  · rintro _ ⟨g, hg, rfl⟩
    have h1 := key (toSL g)
    have h2 : Real.cosh (dist (⟨0, 1, one_pos⟩ : H3) (smulH (toSL g) ⟨0, 1, one_pos⟩)) ≤ Real.cosh r :=
      Real.cosh_le_cosh.2 (by
        rw [abs_of_nonneg dist_nonneg, abs_of_nonneg (dist_nonneg.trans hg)]; exact hg)
    have n1 := normSq_nonneg (e00 (ent (toSL g)))
    have n2 := normSq_nonneg (e01 (ent (toSL g)))
    have n3 := normSq_nonneg (e10 (ent (toSL g)))
    have n4 := normSq_nonneg (e11 (ent (toSL g)))
    exact ⟨⟨show normSq (e00 (ent (toSL g))) ≤ _ by linarith,
      show normSq (e01 (ent (toSL g))) ≤ _ by linarith⟩,
      ⟨show normSq (e10 (ent (toSL g))) ≤ _ by linarith,
      show normSq (e11 (ent (toSL g))) ≤ _ by linarith⟩⟩
  · intro g _ g' _ h
    simp only [Prod.mk.injEq] at h
    exact SL_ext h.1.1 h.1.2 h.2.1 h.2.2

end QOU.HyperbolicVolume
