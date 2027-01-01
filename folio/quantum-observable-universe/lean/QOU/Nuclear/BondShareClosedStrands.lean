import BraidKnotOctonion.CupCapTrace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import QOU.Nuclear.SpectralMeasureUnit

/-!
# Three choices compared with the share of a bond on four closed strands

`BraidKnotOctonion/CupCapTrace.lean` proves that one bond on four two-state strands closed to the
vacuum has share `1/2`, at every `q`. Here:

* `turnback_excluded`, `oneCell_excluded`: for `q > 0`, `q ≠ 1`, neither `1/[2]` nor `q³/(q² + 1)`
  is that share.
* `unit_independent`: rescaling the pair current unit keeps every resistance ratio and breaks the
  electron-unit choice, so that choice does not follow from the ratios.

What is not derived: that a nuclear bond is read on a closed tetrahedron, by this trace. No measured
value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondShareClosedStrands

section Share

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The turnback share is not the four-strand share** for `q ≠ 1`. -/
theorem turnback_excluded {q s : K} (hq : q ≠ 1) (hs : s * (q ^ 2 + 1) = q) : 2 * s ≠ 1 := by
  intro h
  have h2 : (q - 1) ^ 2 = 0 := by linear_combination 2 * hs - (q ^ 2 + 1) * h
  exact hq (sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h2))

/-- **The one-cell share is not the four-strand share** for `0 < q ≠ 1`. -/
theorem oneCell_excluded {q s : K} (h0 : 0 < q) (hq : q ≠ 1) (hs : s * (q ^ 2 + 1) = q ^ 3) :
    2 * s ≠ 1 := by
  intro h
  have h2 : (q - 1) * (2 * q ^ 2 + q + 1) = 0 := by
    linear_combination (q ^ 2 + 1) * h - 2 * hs
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact hq (sub_eq_zero.mp h3)
  · have := sq_nonneg q
    linarith

end Share

section Unit

open QOU.Nuclear.SpectralMeasureUnit

variable {K : Type*} [CommRing K] [IsDomain K]

/-- **The electron-unit choice does not follow from the resistance ratios.** If a unit `I` meets it
with `m_e ≠ 0`, then for every `c ≠ 1` the rescaled unit `c I` gives the same ratios and fails it. -/
theorem unit_independent {q I me c r₁ r₂ b₁ b₂ : K} [h : GeneratorModeUnit K q I me] (hme : me ≠ 0)
    (hc : c ≠ 1) (h₁ : b₁ = I * r₁) (h₂ : b₂ = I * r₂) :
    (c * b₁ = c * I * r₁ ∧ c * b₂ = c * I * r₂ ∧ c * b₁ * r₂ = c * b₂ * r₁) ∧
      ¬ GeneratorModeUnit K q (c * I) me := by
  refine ⟨⟨by rw [h₁]; ring, by rw [h₂]; ring, by rw [h₁, h₂]; ring⟩, fun h' => hc ?_⟩
  have e := h'.unit_eq
  rw [mul_assoc, h.unit_eq] at e
  exact mul_right_cancel₀ hme (by rw [e, one_mul])

end Unit

end QOU.Nuclear.BondShareClosedStrands
