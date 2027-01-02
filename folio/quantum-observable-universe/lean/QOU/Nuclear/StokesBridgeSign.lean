import QOU.Nuclear.StokesDTBPSBridge
import QOU.Nuclear.StokesIndexCount52

/-!
# The Stokes constants as dimensions: the sign, and what the bridge leaves free

At `q → 0` and `x = 1` the Stokes matrix `S⁺` of the knot `5₂` of Garoufalidis, Gu and Mariño is a product of
three elementary factors. Its Stokes constants are the off-diagonal entries of the factors: `-3`, `3` and `4`.

* `not_dimension`: the matrix is this product, and `-3` is not the dimension of a space. So the rule "every Stokes
  constant is the dimension of a space of BPS states" is false. The rule has to say which constants it is
  about, or take a graded space and its Euler characteristic.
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
    M3.mul (M3.mul (⟨1, 0, 0, 0, 1, 0, -3, 0, 1⟩ : M3 ℚ) ⟨1, 0, 0, 0, 1, 0, 0, 3, 1⟩)
        ⟨1, 4, 0, 0, 1, 0, 0, 0, 1⟩ = splus0 1 ∧ ¬ ∃ d : ℕ, (d : ℚ) = -3 := by
  refine ⟨?_, fun ⟨d, hd⟩ => ?_⟩
  · have h := (splus_qzero_factorisation (1 : ℚ)).1
    have h3 : sx (1 : ℚ) = 3 := by norm_num [sx]
    rw [h3] at h
    norm_num at h ⊢
    exact h
  · have := d.cast_nonneg (α := ℚ); linarith

theorem eulerCharacteristic (k : ℤ) : ∃ a b : ℕ, (a : ℤ) - b = k :=
  ⟨k.toNat, (-k).toNat, Int.toNat_sub_toNat_neg k⟩

theorem bridge_of_any {Knot : Type*} (s : Knot → ℤ) :
    ∃ B : StokesDTBPSBridge Knot, B.stokesConstant = s :=
  ⟨⟨s, s, s, fun _ => rfl, fun _ => rfl⟩, rfl⟩

end QOU.QBeta.StokesBridgeSign
