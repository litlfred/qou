import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal.OnCircleNeZero
import QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal

/-!
# `FiveTwoDiscriminantReal`, step 5 of 6: `onCircle_add_inv`

Split from `QOU.Transcendental.Nuclear.FiveTwoDiscriminantReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 onCircle_add_inv
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.FiveTwoDiscriminant


/-- `x + 1/x = u` at the circle point. -/
theorem onCircle_add_inv {u : ℝ} (h2 : -2 ≤ u) (h2' : u ≤ 2) :
    onCircle u + 1 / onCircle u = (u : ℂ) := by
  have hne := onCircle_ne_zero h2 h2'
  have hsq : onCircle u * (starRingEnd ℂ) (onCircle u) = 1 := by
    rw [Complex.mul_conj]
    exact_mod_cast congrArg (fun r : ℝ => (r : ℂ)) (normSq_onCircle h2 h2')
  have hinv : 1 / onCircle u = (starRingEnd ℂ) (onCircle u) := by
    field_simp
    linear_combination -hsq
  rw [hinv]
  simp only [onCircle, Complex.ext_iff, Complex.add_re, Complex.add_im, Complex.conj_re,
    Complex.conj_im, Complex.ofReal_re, Complex.ofReal_im]
  constructor <;> ring

end QOU.QBeta.FiveTwoDiscriminant
