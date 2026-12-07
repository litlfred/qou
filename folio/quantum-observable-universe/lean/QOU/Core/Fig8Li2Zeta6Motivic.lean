import QOU.Core.WeightTwoMotivicLayer

set_option autoImplicit false

/-!
# The motivic data of `Li₂(ζ₆)` on the weight ≤ 2 layer: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap`**
(per-theorem strangler, issue #11909). Names, namespace and statements unchanged. The elements
`li2Zeta6Re = li2m 0 (1/36)` and `li2Zeta6Im = li2m (1/2) 0` of `ℚ[L, f₂]` and their `D₂`
(new-primitive coefficient) are pure motivic algebra; the real periods `per` of them stay in
the Transcendental module.
-/

namespace QOU.Archimedean.Fig8Motive
open MvPolynomial QOU.Core.WeightTwoMotivicLayer

/-- The Chern–Simons (area) sector of weight two: pure `L²`, no new primitive. -/
theorem D₂_li2m_eq_zero_iff (c r : ℚ) : D₂ (li2m c r) = 0 ↔ c = 0 := by
  rw [D₂_li2m]
  constructor
  · intro h; exact (MvPolynomial.C_eq_zero).mp h
  · rintro rfl; simp

/-- Motivic real part of `Li₂(ζ₆)`: `(1/36)·L²`. -/
noncomputable def li2Zeta6Re : MotAlg := li2m 0 (1 / 36)

/-- Motivic imaginary part of `Li₂(ζ₆)`: `(1/2)·f₂`. -/
noncomputable def li2Zeta6Im : MotAlg := li2m (1 / 2) 0

/-- The real part sits in the area/CS sector (`D₂ = 0`). -/
theorem D₂_li2Zeta6Re : D₂ li2Zeta6Re = 0 := (D₂_li2m_eq_zero_iff 0 _).2 rfl

/-- The imaginary part carries the new primitive (`D₂ = 1/2`). -/
theorem D₂_li2Zeta6Im : D₂ li2Zeta6Im = MvPolynomial.C (1 / 2 : ℚ) := D₂_li2m _ _

end QOU.Archimedean.Fig8Motive
