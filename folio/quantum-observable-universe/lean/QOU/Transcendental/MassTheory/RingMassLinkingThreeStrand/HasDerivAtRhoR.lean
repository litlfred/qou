import QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand.HasDerivAtGenR

/-!
# `RingMassLinkingThreeStrand`, step 2 of 5: `hasDerivAt_rhoR`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RingMassLinkingThreeStrand.lean`.

Archimedean step: T3 hasDerivAt_rhoR
-/

namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
/-- **The jet is the derivative**: `∂_q ρ_q(w)|_{q=1} = Q w`, entrywise. -/
theorem hasDerivAt_rhoR (w : List Letter) (i k : Fin 2) :
    HasDerivAt (fun q => rhoR q w i k) ((toR (Q w)) i k) 1 := by
  induction w generalizing i k with
  | nil =>
    simpa [rhoR, Q] using hasDerivAt_const (1 : ℝ) ((1 : Matrix (Fin 2) (Fin 2) ℝ) i k)
  | cons l w ih =>
    have h0 := (hasDerivAt_genR l i 0).mul (ih 0 k)
    have h1 := (hasDerivAt_genR l i 1).mul (ih 1 k)
    have := h0.add h1
    simp only [rhoR, Matrix.mul_apply, Fin.sum_univ_two]
    convert this using 1
    rw [genR_one, rhoR_one]
    simp only [Q, toR, Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Int.cast_add, Int.cast_mul]
    fin_cases i <;> simp <;> ring

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
