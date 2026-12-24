import QOU.Transcendental.MassTheory.AndersenMistegardBorel.BorelCorePoleIff

/-!
# `AndersenMistegardBorel`, step 12 of 17: `polePt_zeta`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 polePt_zeta
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles
variable {n : ℕ}

/-- In `ζ = (w/κ)²` with `κ² = 2πiP`, the point `w = iπm` is `ζ = iπm²/(2P)`. -/
lemma polePt_zeta {κ : ℂ} {P : ℕ} (hκ : κ ^ 2 = 2 * π * I * P) (hP : P ≠ 0) (m : ℤ) :
    (polePt m / κ) ^ 2 = (m : ℂ) ^ 2 * π * I / (2 * P) := by
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    have : (2 * π * I * P : ℂ) ≠ 0 := by
      have := Nat.cast_ne_zero (R := ℂ).mpr hP
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero
        (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero) this
    exact this (by rw [← hκ]; ring)
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  rw [div_pow, hκ]
  unfold polePt
  field_simp

end Poles
end QOU.Mass.AndersenMistegard
