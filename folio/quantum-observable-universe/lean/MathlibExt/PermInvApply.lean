/-
Copyright (c) 2026 Quantum Observable Universe Contributors.
Released under CC BY 4.0 as described in the repository LICENSE.

The two evaluation lemmas `Equiv.Perm.apply_inv_self` and
`Equiv.Perm.inv_apply_self` were deprecated and then removed from Mathlib
(Mathlib #37118, "remove declarations deprecated between 2021-03-24 and
2025-09-24").  Many qou files still use them by name, so they are restated
here, each proved from `Equiv.apply_symm_apply` / `Equiv.symm_apply_apply`
exactly as Mathlib proved them.
-/
import Mathlib.Algebra.Group.End

namespace Equiv.Perm

variable {α : Type*}

@[simp]
theorem inv_apply_self (f : Perm α) (x : α) : f⁻¹ (f x) = x :=
  f.symm_apply_apply x

@[simp]
theorem apply_inv_self (f : Perm α) (x : α) : f (f⁻¹ x) = x :=
  f.apply_symm_apply x

end Equiv.Perm
