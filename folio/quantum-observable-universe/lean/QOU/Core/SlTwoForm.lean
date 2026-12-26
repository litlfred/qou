import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The invariant 3-form of `SL₂` on a product of two maps: algebra over a commutative ring

An element of `sl₂` is `x = (h, e, f)`, for the trace-free matrix with the rows `h, e` and `f, -h`. Let `s` be a map from a space with
three coordinates to `SL₂`, and let `A i` be the element `s⁻¹ ∂ᵢs` of `sl₂`. The pullback of the invariant form `h ∧ e ∧ f` is
`tri (A 0) (A 1) (A 2)`.

* `left_comm`: the Maurer–Cartan equation. `left_mul_inv`: the logarithmic derivative of `s u⁻¹`.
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

/-- `g⁻¹ x` for `g` with the rows `a, b` and `c, d`, and a matrix with the entries `x`, `y`, `z`, `w`: the entries `h, e, f`. -/
def left (a b c d x y z w : R) : Fin 3 → R := ![d * x - b * z, d * y - b * w, a * z - c * x]

/-- `x = g (g⁻¹ x)` for a tangent matrix `x`, in entries. -/
theorem eq_mul_left {a b c d x y z w : R} (h : a * d - b * c = 1) (t : a * w + d * x - b * z - c * y = 0) :
    x = a * (d * x - b * z) + b * (a * z - c * x) ∧ y = a * (d * y - b * w) - b * (d * x - b * z) ∧
      z = c * (d * x - b * z) + d * (a * z - c * x) ∧ w = c * (d * y - b * w) - d * (d * x - b * z) :=
  ⟨by linear_combination -x * h, by linear_combination -y * h + b * t, by linear_combination -z * h, by linear_combination -w * h + d * t⟩

/-- **The Maurer–Cartan equation.** Let `g` have the entries `a, b, c, d` with `ad - bc = 1`. Let `x, y, z, w` be the derivatives of the
entries in one direction, and `x', y', z', w'` the ones in another direction. Both are tangent to `ad - bc = 1`. The left-hand side is what
remains of `∂'(g⁻¹ ∂g) - ∂(g⁻¹ ∂'g)` when the second derivatives cancel. -/
theorem left_comm {a b c d x y z w x' y' z' w' : R} (h : a * d - b * c = 1) (t : a * w + d * x - b * z - c * y = 0)
    (t' : a * w' + d * x' - b * z' - c * y' = 0) :
    (![w' * x - y' * z - (w * x' - y * z'), w' * y - y' * w - (w * y' - y * w'), x' * z - z' * x - (x * z' - z * x')] : Fin 3 → R) =
      br (left a b c d x y z w) (left a b c d x' y' z' w') := by
  obtain ⟨h1, h2, h3, h4⟩ := eq_mul_left h t
  obtain ⟨h1', h2', h3', h4'⟩ := eq_mul_left h t'
  simp only [left, br, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  generalize d * x - b * z = p at *
  generalize d * y - b * w = q at *
  generalize a * z - c * x = r at *
  generalize d * x' - b * z' = p' at *
  generalize d * y' - b * w' = q' at *
  generalize a * z' - c * x' = r' at *
  subst h1 h2 h3 h4 h1' h2' h3' h4'
  funext i
  fin_cases i <;> simp
  · linear_combination (q * r' - r * q') * h
  · linear_combination 2 * (p * q' - q * p') * h
  · linear_combination 2 * (r * p' - p * r') * h

/-- `r⁻¹ x r`, where `r` has the rows `a, b` and `c, d`, and `ad - bc = 1`. -/
def conj (a b c d : R) (x : Fin 3 → R) : Fin 3 → R :=
  ![(a * d + b * c) * x 0 + c * d * x 1 - a * b * x 2, 2 * b * d * x 0 + d ^ 2 * x 1 - b ^ 2 * x 2,
    -(2 * a * c * x 0) - c ^ 2 * x 1 + a ^ 2 * x 2]

/-- **The logarithmic derivative of `g v⁻¹`** is that of `g` minus that of `v`, conjugated by `v⁻¹`. Here `g` has the entries `a, b, c, d`
and the derivative `x, y, z, w`, and `v` has the entries `a', b', c', d'` and the derivative `x', y', z', w'`. -/
theorem left_mul_inv {a b c d x y z w a' b' c' d' x' y' z' w' : R} (h : a * d - b * c = 1) (t : a * w + d * x - b * z - c * y = 0)
    (h' : a' * d' - b' * c' = 1) (t' : a' * w' + d' * x' - b' * z' - c' * y' = 0) :
    left (a * d' - b * c') (b * a' - a * b') (c * d' - d * c') (d * a' - c * b')
      (x * d' + a * w' - (y * c' + b * z')) (y * a' + b * x' - (x * b' + a * y')) (z * d' + c * w' - (w * c' + d * z'))
      (w * a' + d * x' - (z * b' + c * y')) = conj d' (-b') (-c') a' (left a b c d x y z w - left a' b' c' d' x' y' z' w') := by
  obtain ⟨h1, h2, h3, h4⟩ := eq_mul_left h t
  obtain ⟨h1', h2', h3', h4'⟩ := eq_mul_left h' t'
  simp only [left, conj, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons]
  generalize d * x - b * z = p at *
  generalize d * y - b * w = q at *
  generalize a * z - c * x = r at *
  generalize d' * x' - b' * z' = p' at *
  generalize d' * y' - b' * w' = q' at *
  generalize a' * z' - c' * x' = r' at *
  subst h1 h2 h3 h4 h1' h2' h3' h4'
  funext i
  fin_cases i <;> simp
  · linear_combination ((d' * a' + b' * c') * (p - p') - c' * a' * (q - q') + d' * b' * (r - r')) * h
  · linear_combination (-(2 * b' * a' * (p - p')) + a' ^ 2 * (q - q') - b' ^ 2 * (r - r')) * h
  · linear_combination (2 * d' * c' * (p - p') - c' ^ 2 * (q - q') + d' ^ 2 * (r - r')) * h

/-- **The 3-form in terms of the entries `a`, `b`, `d` of `g`**: `b · h ∧ e ∧ f = dd ∧ da ∧ db`. The derivatives of the entries `a, b, c, d`
in the direction `k` are `x k`, `y k`, `z k`, `w k`. -/
theorem tri_left {a b c d : R} (x y z w : Fin 3 → R) (h : a * d - b * c = 1) (t : ∀ k, a * w k + d * x k - b * z k - c * y k = 0) :
    tri (left a b c d (x 0) (y 0) (z 0) (w 0)) (left a b c d (x 1) (y 1) (z 1) (w 1)) (left a b c d (x 2) (y 2) (z 2) (w 2)) * b =
      w 0 * (x 1 * y 2 - x 2 * y 1) + w 1 * (x 2 * y 0 - x 0 * y 2) + w 2 * (x 0 * y 1 - x 1 * y 0) := by
  have e := fun k => eq_mul_left h (t k)
  simp only [left, tri, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  rw [(e 0).2.2.2, (e 1).2.2.2, (e 2).2.2.2]
  have ex := fun k => (e k).1
  have ey := fun k => (e k).2.1
  generalize hp : (fun k => d * x k - b * z k) = p at *
  generalize hq : (fun k => d * y k - b * w k) = q at *
  generalize hr : (fun k => a * z k - c * x k) = r at *
  have hp := congrFun hp
  have hq := congrFun hq
  have hr := congrFun hr
  simp only at hp hq hr
  simp only [hp, hq, hr] at ex ey ⊢
  rw [ex 0, ex 1, ex 2, ey 0, ey 1, ey 2]
  ring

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
