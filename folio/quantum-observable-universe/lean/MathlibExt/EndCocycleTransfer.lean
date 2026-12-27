/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.EndTranspose

set_option autoImplicit false

/-!
# The cocycles of two fundamental solutions

If `U = V M` and `U' = V' M'`, and `M` satisfies the transformation law, then the cocycle of `U` is that of `V`.
Over any commutative ring.

-- Ref: [garoufalidis-wheeler-modular] eq. (72).
-/

namespace Module.End

/-- **Equation (72)**: from `U = V M` at two points and the law for `M`, the cocycle of `U` is that of `V`; and `V` is invertible. -/
theorem cocycle_transfer {R : Type*} [CommRing R] {r : ℕ} {U U' V V' M M' : Module.End R (Fin r → R)} {d d' : Fin r → R} (h : U = V * M) (h' : U' = V' * M')
    (law : M' = M * scale d') (hd : ∀ i, d' i * d i = 1) (hU : IsUnit U) : IsUnit V ∧ U' * scale d * Ring.inverse U = V' * Ring.inverse V := by
  have hV : IsUnit V := IsUnit.of_mul_eq_one (a := (N := M * Ring.inverse U)) (by rw [← mul_assoc, ← h, Ring.mul_inverse_cancel _ hU])
  have hM : IsUnit M := by
    have : M = Ring.inverse V * U := by rw [h, ← mul_assoc, Ring.inverse_mul_cancel _ hV, one_mul]
    rw [this]; exact hV.ringInverse.mul hU
  have k1 : scale d' * scale d = 1 := by rw [scale_mul, ← scale_one]; congr 1; funext i; exact hd i
  refine ⟨hV, ?_⟩
  rw [h', law, h, inverse_mul_rev hV hM, mul_assoc _ _ (scale _), mul_assoc M, k1, mul_one, ← mul_assoc, Ring.mul_inverse_cancel_right _ _ hM]

end Module.End
