import QOU.Transcendental.MathlibExt.QDiffSummation.HasSumLaurent
import QOU.Transcendental.MathlibExt.QDiffSummation.DifferentiableOnLaurent
import QOU.Transcendental.MathlibExt.QDiffSummation.ResolventBound

/-!
# One block: existence

Archimedean step: T1 exists_solution
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- Let `|q| > 1` and let no power of `q` be in the spectrum of the invertible operator `M`. For
every `V` holomorphic on `ℂ \ {0}` the equation `G(q z) = M G(z) + V(z)` has a holomorphic solution
on `ℂ \ {0}`, with the coefficients `Gₙ = (qⁿ - M)⁻¹ Vₙ`. -/
theorem exists_solution {q : ℂ} (hq : 1 < ‖q‖) (M : (E →L[ℂ] E)ˣ)
    (hM : ∀ n : ℤ, IsUnit (q ^ n • (1 : E →L[ℂ] E) - M)) {V : ℂ → E}
    (hV : DifferentiableOn ℂ V {0}ᶜ) :
    ∃ G : ℂ → E, DifferentiableOn ℂ G {0}ᶜ ∧ ∀ z : ℂ, z ≠ 0 →
      G (q * z) = (M : E →L[ℂ] E) (G z) + V z := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  let R : ℤ → E →L[ℂ] E := fun n => (((hM n).unit⁻¹ : (E →L[ℂ] E)ˣ) : E →L[ℂ] E)
  have hR1 : ∀ n, R n * (q ^ n • (1 : E →L[ℂ] E) - M) = 1 := fun n => (hM n).val_inv_mul
  have hR2 : ∀ n, (q ^ n • (1 : E →L[ℂ] E) - M) * R n = 1 := fun n => (hM n).mul_val_inv
  obtain ⟨C, hC⟩ := exists_norm_resolvent_le hq M hR1
  obtain ⟨G, hG, hs⟩ := exists_laurent_sum (a := fun n => R n (laurentCoeff V n)) fun r hr => by
    obtain ⟨B, hB⟩ := exists_norm_laurentCoeff_le hV hr
    refine ⟨C * B, fun n => ?_⟩
    have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0)
    calc ‖R n (laurentCoeff V n)‖ * r ^ n ≤ C * ‖laurentCoeff V n‖ * r ^ n :=
          mul_le_mul_of_nonneg_right ((R n).le_of_opNorm_le (hC n) _) (zpow_nonneg hr.le _)
      _ = C * (‖laurentCoeff V n‖ * r ^ n) := mul_assoc _ _ _
      _ ≤ C * B := mul_le_mul_of_nonneg_left (hB n) hC0
  refine ⟨G, hG, fun z hz => (hs _ (mul_ne_zero hq0 hz)).unique ?_⟩
  refine (((M : E →L[ℂ] E).hasSum (hs z hz)).add (hasSum_laurent hV hz)).congr_fun fun n => ?_
  have h := congrArg (fun T : E →L[ℂ] E => T (laurentCoeff V n)) (hR2 n)
  simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply] at h
  rw [map_smul, ← smul_add, mul_zpow, mul_comm, mul_smul]
  congr 1
  rw [← sub_eq_iff_eq_add'.1 h]

end MathlibExt.QDiffSummation
