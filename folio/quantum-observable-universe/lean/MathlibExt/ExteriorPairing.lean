/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating

/-!
# Alternating pairings factor through the exterior square

For an additive commutative group `M`, a biadditive pairing `β : M × M → G` with `β a a = 0` extends to an additive map on the exterior
algebra of `M` over `ℤ` that sends `ι a * ι b` to `β a b` (`ExteriorAlgebra.liftPairing`, `ExteriorAlgebra.liftPairing_ι_mul_ι`). So a
combination of pairs that is zero in the exterior square is zero under every alternating pairing.
-/

namespace ExteriorAlgebra

variable {M G : Type*} [AddCommGroup M] [AddCommGroup G]

/-- A biadditive pairing that vanishes on the diagonal, as an alternating map of two variables. -/
def pairingAlternating (β : M →+ M →+ G) (hβ : ∀ a, β a a = 0) : M [⋀^Fin 2]→ₗ[ℤ] G where
  toFun v := β (v 0) (v 1)
  map_update_add' v i x y := by
    fin_cases i <;> simp [Function.update]
  map_update_smul' v i c x := by
    fin_cases i <;> simp [Function.update]
  map_eq_zero_of_eq' v i j hij hne := by
    have h : v 0 = v 1 := by
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hne | exact hij | exact hij.symm
    rw [h, hβ]

/-- The additive map on the exterior algebra that is the pairing in degree two and zero in every other degree. -/
noncomputable def liftPairing (β : M →+ M →+ G) (hβ : ∀ a, β a a = 0) : ExteriorAlgebra ℤ M →+ G :=
  (liftAlternating (R := ℤ) fun
    | 2 => pairingAlternating β hβ
    | _ => 0).toAddMonoidHom

/-- The pairing factors through the product of two generators. -/
@[simp] theorem liftPairing_ι_mul_ι (β : M →+ M →+ G) (hβ : ∀ a, β a a = 0) (a b : M) :
    liftPairing β hβ (ι ℤ a * ι ℤ b) = β a b := by
  have h := liftAlternating_apply_ιMulti (R := ℤ) (n := 2)
    (fun | 2 => pairingAlternating β hβ | _ => 0) ![a, b]
  simpa [ιMulti_apply, liftPairing, pairingAlternating] using h

end ExteriorAlgebra
