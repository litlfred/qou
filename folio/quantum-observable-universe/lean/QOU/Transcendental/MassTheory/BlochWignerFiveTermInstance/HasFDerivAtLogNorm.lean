import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtReOfHasDerivAt

/-!
# `BlochWignerFiveTermInstance`, step 4 of 24: `hasFDerivAt_log_norm`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_log_norm
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- `log ‖z‖` has derivative `v ↦ Re (v / z)` off `0`. -/
theorem hasFDerivAt_log_norm {z : ℂ} (hz : z ≠ 0) :
    HasFDerivAt (fun w : ℂ => Real.log ‖w‖)
      (Complex.reCLM.comp ((ContinuousLinearMap.mul ℝ ℂ) z⁻¹)) z := by
  by_cases hs : z ∈ slitPlane
  · have h := hasFDerivAt_re_of_hasDerivAt (Complex.hasStrictDerivAt_log hs).hasDerivAt
    convert h using 1
    funext w; simp [Complex.log_re]
  · have hs' : -z ∈ slitPlane := by
      rw [Complex.mem_slitPlane_iff] at hs ⊢
      push_neg at hs
      rcases hs with ⟨h1, h2⟩
      left; simp
      rcases lt_or_eq_of_le h1 with h | h
      · linarith
      · exfalso; exact hz (Complex.ext (by simpa using h) (by simpa using h2))
    have hl := (Complex.hasStrictDerivAt_log hs').hasDerivAt
    have hneg : HasDerivAt (fun w : ℂ => Complex.log (-w)) ((-z)⁻¹ * -1) z :=
      hl.comp z (hasDerivAt_neg z)
    have h := hasFDerivAt_re_of_hasDerivAt hneg
    convert h using 1
    · funext w; simp [Complex.log_re]
    · ext v; simp [inv_neg]

end QOU.Archimedean.FiveTermProof
