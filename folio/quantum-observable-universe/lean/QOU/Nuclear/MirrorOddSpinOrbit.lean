import Mathlib.Tactic

/-!
# QOU.Nuclear.MirrorOddSpinOrbit — conjecture carrier for a bar-odd spin-orbit coupling

`conj:mirror-odd-spin-orbit` (Reading). Proved, generic field: the two bar-odd candidates
`tanh(λ/2) = (q−1)/(q+1)` and `(q − q⁻¹)/4` are odd under `q ↦ q⁻¹` (`tanhHalf_odd`,
`quarterSinh_odd`). The class `MirrorOddSpinOrbit`
(no instance) states what a derivation must supply: a coupling `C` odd under `q ↦ q⁻¹`, a
radial coefficient `D` with `4 D = C` and `C = 2·tanh(λ/2)` in the `l·s` convention. Which `D` is
an underived radial choice; nothing numerical enters this file.
-/

set_option linter.dupNamespace false
namespace QOU.Nuclear.MirrorOddSpinOrbit

variable {R : Type*} [Field R]

/-- `tanh(λ/2)` at `q = e^λ`. -/
def tanhHalf (q : R) : R := (q - 1) / (q + 1)

/-- `(q − q⁻¹)/4`. -/
def quarterSinh (q : R) : R := (q - q⁻¹) / 4

theorem tanhHalf_odd {q : R} (h0 : q ≠ 0) (h1 : q + 1 ≠ 0) (h2 : 1 + q ≠ 0) :
    tanhHalf q⁻¹ = - tanhHalf q := by
  unfold tanhHalf
  have : q⁻¹ + 1 = (1 + q) / q := by field_simp
  rw [this]
  field_simp
  ring

theorem quarterSinh_odd (q : R) : quarterSinh q⁻¹ = - quarterSinh q := by
  unfold quarterSinh
  rw [inv_inv]; ring

/-- A derivation must provide a bar-odd coupling with `C = 2 tanh(λ/2)` and `4 D = C`. -/
class MirrorOddSpinOrbit (R : Type*) [Field R] (q : R) where
  C : R → R
  D : R → R
  odd : ∀ x : R, x ≠ 0 → C x⁻¹ = - C x
  coupling : C q = 2 * tanhHalf q
  radial : 4 * D q = C q

end QOU.Nuclear.MirrorOddSpinOrbit
