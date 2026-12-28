import QOU.Core.SlTwoForm

/-!
# Three frames: the algebra of the 2-form `tr(a ∧ b)`

Let `a, b, a', b'` be the values in two directions of `sl₂`-valued 1-forms `A` and `U`, and so on. For three frames `s`, `s u⁻¹`, `s v⁻¹` the
2-forms that compare them add up to `-tr(U ∧ V)`, where `U = u⁻¹du` and `V = v⁻¹dv`. All statements hold over every commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SlTwoForm

variable {R : Type*} [CommRing R]

/-- **The trace form is invariant under conjugation.** -/
theorem tr_conj {a b c d : R} (h : a * d - b * c = 1) (x y : Fin 3 → R) : tr (conj a b c d x) (conj a b c d y) = tr x y := by
  have e : tr (conj a b c d x) (conj a b c d y) = (a * d - b * c) ^ 2 * tr x y := by
    simp only [tr, conj, vec_zero, vec_one, vec_two]; ring
  rw [e, h, one_pow, one_mul]

/-- **Three frames.** `A, U, V` and `A', U', V'` are the values of the 1-forms in two directions. -/
theorem tr_three (A U V A' U' V' : Fin 3 → R) :
    (tr A U' - tr A' U) - (tr A V' - tr A' V) + (tr (A - U) (V' - U') - tr (A' - U') (V - U)) = -(tr U V' - tr U' V) := by
  simp only [tr, Pi.sub_apply]; ring

end QOU.Core.SlTwoForm
