/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.EndEntries

set_option autoImplicit false

/-!
# The transpose of an endomorphism of `Rⁿ`

`Module.End.transp` over a commutative ring, in terms of entries: it reverses products, fixes the scalings
of the coordinates and commutes with the inverse.
-/

namespace Module.End

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The transpose of an endomorphism of `Rⁿ`. -/
def transp (M : Module.End R (Fin n → R)) : Module.End R (Fin n → R) := ofEntries fun i j => entry M j i

theorem entry_transp (M : Module.End R (Fin n → R)) (i j : Fin n) : entry (transp M) i j = entry M j i := entry_ofEntries _ _ _

theorem transp_mul (M N : Module.End R (Fin n → R)) : transp (M * N) = transp N * transp M := by
  refine ext_entry fun i j => ?_
  rw [entry_transp, entry_mul, entry_mul]
  exact Finset.sum_congr rfl fun k _ => by rw [entry_transp, entry_transp, mul_comm]

theorem transp_transp (M : Module.End R (Fin n → R)) : transp (transp M) = M :=
  ext_entry fun i j => by rw [entry_transp, entry_transp]

theorem transp_scale (d : Fin n → R) : transp (scale d) = scale d := by
  refine ext_entry fun i j => ?_
  rw [entry_transp, entry, entry, scale_apply, scale_apply, Pi.single_apply, Pi.single_apply]
  rcases eq_or_ne i j with rfl | h
  · rfl
  · rw [if_neg h, if_neg h.symm, mul_zero, mul_zero]

theorem transp_one : transp (1 : Module.End R (Fin n → R)) = 1 := by
  rw [← scale_one, transp_scale]

theorem isUnit_transp {M : Module.End R (Fin n → R)} (h : IsUnit M) : IsUnit (transp M) :=
  IsUnit.of_mul_eq_one (a := transp M) (transp (Ring.inverse M)) (by rw [← transp_mul, Ring.inverse_mul_cancel _ h, transp_one])

theorem inverse_transp {M : Module.End R (Fin n → R)} (h : IsUnit M) : Ring.inverse (transp M) = transp (Ring.inverse M) :=
  inverse_eq_of_mul_eq_one (by rw [← transp_mul, Ring.inverse_mul_cancel _ h, transp_one])

end Module.End
