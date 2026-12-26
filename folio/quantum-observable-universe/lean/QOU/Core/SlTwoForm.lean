import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The invariant 3-form of `SL₂` on a product of two maps: algebra over a commutative ring

An element of `sl₂` is `x = (h, e, f)`, for the trace-free matrix with the rows `h, e` and `f, -h`. Let `s` be a map from a space with
three coordinates to `SL₂`, and let `A i` be the element `s⁻¹ ∂ᵢs` of `sl₂`. The pullback of the invariant form `h ∧ e ∧ f` is
`tri (A 0) (A 1) (A 2)`.

* `tri_add`: for a product `s r`, with `B i = ∂ᵢr r⁻¹`, the form is `tri` of `A i + B i`, up to conjugation by `r`. It is the sum of the
  forms of `s` and of `r`, up to a divergence. `A` and `B` satisfy the Maurer–Cartan equations.
* `tri_conj`: the form is invariant under conjugation.
* `tri_comb`: under a change of the coordinates the form is multiplied by the Jacobian determinant.

This is the reason why the Chern–Simons invariant changes by a multiple of a constant when the frame field changes. All statements hold
over every commutative ring. The same identity for unit quaternions is `QOU.TripleLinking.vol3_add`.

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §3.
-/

set_option autoImplicit false

namespace QOU.Core.SlTwoForm

variable {R : Type*} [CommRing R]

/-- The determinant of three elements of `sl₂` in the coordinates `h, e, f`. -/
def tri (a b c : Fin 3 → R) : R :=
  a 0 * (b 1 * c 2 - b 2 * c 1) - b 0 * (a 1 * c 2 - a 2 * c 1) + c 0 * (a 1 * b 2 - a 2 * b 1)

/-- The trace of the product. -/
def tr (a b : Fin 3 → R) : R := 2 * (a 0 * b 0) + a 1 * b 2 + a 2 * b 1

/-- The commutator. -/
def br (a b : Fin 3 → R) : Fin 3 → R :=
  ![a 1 * b 2 - a 2 * b 1, 2 * (a 0 * b 1 - a 1 * b 0), 2 * (a 2 * b 0 - a 0 * b 2)]

theorem tr_br (a b c : Fin 3 → R) : tr a (br b c) = 2 * tri a b c := by
  simp only [tr, br, tri, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring

/-- `r⁻¹ x r`, where `r` has the rows `a, b` and `c, d`, and `ad - bc = 1`. -/
def conj (a b c d : R) (x : Fin 3 → R) : Fin 3 → R :=
  ![(a * d + b * c) * x 0 + c * d * x 1 - a * b * x 2, 2 * b * d * x 0 + d ^ 2 * x 1 - b ^ 2 * x 2,
    -(2 * a * c * x 0) - c ^ 2 * x 1 + a ^ 2 * x 2]

/-- **The 3-form is invariant under conjugation.** -/
theorem tri_conj {a b c d : R} (h : a * d - b * c = 1) (x y z : Fin 3 → R) :
    tri (conj a b c d x) (conj a b c d y) (conj a b c d z) = tri x y z := by
  have e : tri (conj a b c d x) (conj a b c d y) (conj a b c d z) = (a * d - b * c) ^ 3 * tri x y z := by
    simp only [tri, conj, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
  rw [e, h, one_pow, one_mul]

/-- **Change of coordinates:** three combinations of `x, y, z` multiply the form by the determinant of the coefficients. -/
theorem tri_comb (x y z u v w : Fin 3 → R) : tri (fun i => u 0 * x i + u 1 * y i + u 2 * z i)
    (fun i => v 0 * x i + v 1 * y i + v 2 * z i) (fun i => w 0 * x i + w 1 * y i + w 2 * z i) =
      (u 0 * v 1 * w 2 - u 0 * w 1 * v 2 - v 0 * u 1 * w 2 + v 0 * w 1 * u 2 + w 0 * u 1 * v 2 - w 0 * v 1 * u 2) * tri x y z := by
  simp only [tri]; ring

/-- **The 3-form of a product.** `dA k i` and `dB k i` stand for `∂ₖ A i` and `∂ₖ B i`. The last summand is the divergence of
`tr (A ∧ B)`. -/
theorem tri_add {A B : Fin 3 → Fin 3 → R} {dA dB : Fin 3 → Fin 3 → Fin 3 → R} (hA : ∀ k i, dA k i - dA i k = br (A i) (A k))
    (hB : ∀ k i, dB k i - dB i k = br (B k) (B i)) :
    2 * tri (A 0 + B 0) (A 1 + B 1) (A 2 + B 2) = 2 * tri (A 0) (A 1) (A 2) + 2 * tri (B 0) (B 1) (B 2) -
      ((tr (dA 0 1) (B 2) + tr (A 1) (dB 0 2) - (tr (dA 0 2) (B 1) + tr (A 2) (dB 0 1))) +
        (tr (dA 1 2) (B 0) + tr (A 2) (dB 1 0) - (tr (dA 1 0) (B 2) + tr (A 0) (dB 1 2))) +
        (tr (dA 2 0) (B 1) + tr (A 0) (dB 2 1) - (tr (dA 2 1) (B 0) + tr (A 1) (dB 2 0)))) := by
  have a1 := fun j => congrFun (hA 0 1) j
  have a2 := fun j => congrFun (hA 1 2) j
  have a3 := fun j => congrFun (hA 2 0) j
  have b1 := fun j => congrFun (hB 0 1) j
  have b2 := fun j => congrFun (hB 1 2) j
  have b3 := fun j => congrFun (hB 2 0) j
  have l1 : ∀ a a' b : Fin 3 → R, tr (a - a') b = tr a b - tr a' b := fun a a' b => by simp only [tr, Pi.sub_apply]; ring
  have l2 : ∀ a b b' : Fin 3 → R, tr a (b - b') = tr a b - tr a b' := fun a a' b => by simp only [tr, Pi.sub_apply]; ring
  have e1 := l1 (dA 0 1) (dA 1 0) (B 2)
  have e2 := l1 (dA 1 2) (dA 2 1) (B 0)
  have e3 := l1 (dA 2 0) (dA 0 2) (B 1)
  have f1 := l2 (A 2) (dB 0 1) (dB 1 0)
  have f2 := l2 (A 0) (dB 1 2) (dB 2 1)
  have f3 := l2 (A 1) (dB 2 0) (dB 0 2)
  rw [hA] at e1 e2 e3
  rw [hB] at f1 f2 f3
  have key : 2 * tri (A 0 + B 0) (A 1 + B 1) (A 2 + B 2) = 2 * tri (A 0) (A 1) (A 2) + 2 * tri (B 0) (B 1) (B 2) -
      (tr (br (A 1) (A 0)) (B 2) + tr (br (A 2) (A 1)) (B 0) + tr (br (A 0) (A 2)) (B 1) - tr (A 2) (br (B 0) (B 1)) -
        tr (A 0) (br (B 1) (B 2)) - tr (A 1) (br (B 2) (B 0))) := by
    simp only [tri, tr, br, Pi.add_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]
    ring
  rw [key]
  linear_combination -e1 - e2 - e3 + f1 + f2 + f3

end QOU.Core.SlTwoForm
