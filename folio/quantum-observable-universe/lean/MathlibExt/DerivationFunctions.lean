import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.Pi

/-!
# Derivations of the functions on a finite set are zero

`R` is a commutative ring and `V` a finite set. A derivation of `V → R` into a module, with functions
acting the same way on both sides, kills every idempotent, and the functions are spanned by them.
-/

set_option autoImplicit false

namespace DerivationFunctions

variable {R V : Type*} [CommRing R]

/-- A derivation into a symmetric module kills every idempotent. -/
theorem derivation_idempotent {A M : Type*} [CommRing A] [Algebra R A] [AddCommGroup M]
    [Module A M] [Module R M] (D : Derivation R A M) {e : A} (he : e * e = e) : D e = 0 := by
  have h : D e = e • D e + e • D e := by rw [← D.leibniz, he]
  have h1 : e • D e = 0 := by
    have := congrArg (e • ·) h
    simp only [smul_add, smul_smul, he] at this
    exact left_eq_add.mp this
  rw [h, h1, add_zero]

/-- **No hopping between sites**: a derivation of the functions on a finite set of sites into a
module with one action is zero. -/
theorem derivation_functions_eq_zero [Fintype V] [DecidableEq V] {M : Type*} [AddCommGroup M] [Module (V → R) M] [Module R M]
    (D : Derivation R (V → R) M) [IsScalarTower R (V → R) M] : D = 0 := by
  ext f
  have hf : f = ∑ x, f x • (Pi.single x (1 : R) : V → R) := by
    ext y; simp [Finset.sum_apply, Pi.single_apply]
  have hx (x : V) : D (Pi.single x (1 : R)) = 0 :=
    derivation_idempotent D (by rw [← Pi.single_mul, one_mul])
  rw [hf, map_sum]
  simp [hx]

end DerivationFunctions
