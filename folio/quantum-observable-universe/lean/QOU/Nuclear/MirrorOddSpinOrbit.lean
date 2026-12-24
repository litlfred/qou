import Mathlib.Tactic

/-!
# QOU.Nuclear.MirrorOddSpinOrbit — conjecture carrier for a bar-odd spin-orbit coupling

`conj:mirror-odd-spin-orbit` (Reading). Proved, generic commutative ring with `q` a unit
(quotients by `Ring.inverse`, the field division wherever the denominator is a unit): the two bar-odd candidates
`tanh(λ/2) = (q−1)/(q+1)` and `(q − q⁻¹)/4` are odd under `q ↦ q⁻¹` (`tanhHalf_odd`,
`quarterSinh_odd`). The class `MirrorOddSpinOrbit`
(no instance) states what a derivation must supply: a coupling `C` odd under `q ↦ q⁻¹`, a
radial coefficient `D` with `4 D = C` and `C = 2·tanh(λ/2)` in the `l·s` convention. Which `D` is
an underived radial choice; nothing numerical enters this file.
-/

set_option linter.dupNamespace false
namespace QOU.Nuclear.MirrorOddSpinOrbit

variable {R : Type*} [CommRing R]

/-- `tanh(λ/2)` at `q = e^λ`: `(q − 1)/(q + 1)`. -/
noncomputable def tanhHalf (q : Rˣ) : R := ((q : R) - 1) * Ring.inverse ((q : R) + 1)

/-- `(q − q⁻¹)/4`. -/
noncomputable def quarterSinh (q : Rˣ) : R := ((q : R) - ((q⁻¹ : Rˣ) : R)) * Ring.inverse (4 : R)

theorem tanhHalf_odd (q : Rˣ) : tanhHalf q⁻¹ = - tanhHalf q := by
  unfold tanhHalf
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have e : ((q⁻¹ : Rˣ) : R) + 1 = ((q⁻¹ : Rˣ) : R) * ((q : R) + 1) := by
    linear_combination -hq
  rw [e, Ring.mul_inverse_rev' (Commute.all _ _), Ring.inverse_unit]
  simp only [inv_inv]
  linear_combination (Ring.inverse ((q : R) + 1)) * hq

theorem quarterSinh_odd (q : Rˣ) : quarterSinh q⁻¹ = - quarterSinh q := by
  unfold quarterSinh
  rw [inv_inv]; ring

/-- A derivation must provide a bar-odd coupling with `C = 2 tanh(λ/2)` and `4 D = C`. -/
class MirrorOddSpinOrbit (R : Type*) [CommRing R] (q : Rˣ) where
  C : Rˣ → R
  D : Rˣ → R
  odd : ∀ x : Rˣ, C x⁻¹ = - C x
  coupling : C q = 2 * tanhHalf q
  radial : 4 * D q = C q

end QOU.Nuclear.MirrorOddSpinOrbit
