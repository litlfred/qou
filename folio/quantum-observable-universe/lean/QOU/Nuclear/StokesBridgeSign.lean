import QOU.Nuclear.StokesDTBPSBridge
import QOU.Nuclear.StokesIndexCount52

/-!
# The Stokes constants as dimensions: the sign, and what the bridge leaves free

At `q → 0` and `x = 1` the Stokes matrix of the knot `5₂` of Garoufalidis, Gu and Mariño has the
off-diagonal entries `4`, `-3`, `-9`.

* `not_dimension`: two of these entries are not dimensions of any space. So the rule
  "every Stokes constant is the dimension of a space of BPS states" is false for the matrix, and the rule
  has to say which constants it is about, or take a graded space and its Euler characteristic.
* `eulerCharacteristic`: every integer is a difference of two dimensions. So the rule for Euler
  characteristics says nothing unless the graded space is constructed without the Stokes constant.
* `bridge_of_any`: for every assignment of integers to knots there is a bridge with these integers as Stokes
  constants. So `StokesDTBPSBridge` constrains nothing until its second and third field are defined.

-- Ref: [garoufalidis-gu-marino2023peacock]
-/

set_option autoImplicit false

namespace QOU.QBeta.StokesBridgeSign

open StokesIndexCount52

theorem not_dimension :
    (splus0 (1 : ℚ)).a₁₂ = 4 ∧
      (¬ ∃ d : ℕ, (d : ℚ) = (splus0 (1 : ℚ)).a₃₁) ∧ ¬ ∃ d : ℕ, (d : ℚ) = (splus0 (1 : ℚ)).a₃₂ := by
  obtain ⟨-, h, h', h''⟩ := splus_qzero_factorisation (1 : ℚ)
  refine ⟨h, ?_, ?_⟩ <;> rintro ⟨d, hd⟩ <;> have := d.cast_nonneg (α := ℚ) <;> linarith

theorem eulerCharacteristic (k : ℤ) : ∃ a b : ℕ, (a : ℤ) - b = k :=
  ⟨k.toNat, (-k).toNat, Int.toNat_sub_toNat_neg k⟩

theorem bridge_of_any {Knot : Type*} (s : Knot → ℤ) :
    ∃ B : StokesDTBPSBridge Knot, B.stokesConstant = s :=
  ⟨⟨s, s, s, fun _ => rfl, fun _ => rfl⟩, rfl⟩

end QOU.QBeta.StokesBridgeSign
