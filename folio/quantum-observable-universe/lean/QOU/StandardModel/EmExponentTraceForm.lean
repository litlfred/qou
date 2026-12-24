/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# The EM exponent `a` as the charge-line part of the Cartan factor (bean `qou-ov94`)

The Hecke-normalised `gl(n)` R-matrix on the fundamental (Jimbo 1986) acts diagonally as
`q^{(ε_i, ε_j)}` with the trace form of the fundamental: `q` on `e_i ⊗ e_i`, `1` on `e_i ⊗ e_j`.
Split the form orthogonally along a charge vector `Q`. The component along `Q` of `(x, y)` is
`(x, Q)(y, Q) / (Q, Q)`; on basis weights it is `Q_i Q_j / tr(Q²)`. So the exponent `a` in
`q^{a Q₁ Q₂}` is `1 / tr_rep(Q²)` per crossing, once the representation whose trace form
normalises the Cartan factor is named.

Stated ring-first, with no division: `projection_identity` multiplies through by `s = (Q, Q)`.
The second section evaluates the forms on the fundamental `5 = V ⊕ W*` (charges scaled by 3,
weak isospin by 2, so every entry is an integer): `a = 3/4` there, the same form gives the trace
ratio `3/8`, and the same charges on `V` alone or on one generation give different `a`.

**What this does not decide.** Which representation's trace form normalises the Cartan factor.
That is the one premise left for `a`; it is not derived here. No measured value enters.

-- Ref: [jimbo1986]
-/

namespace QOU.StandardModel.EmExponentTraceForm

open Finset

section General

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The trace form of the fundamental on weights: the standard dot product. -/
def form (x y : Fin n → R) : R := ∑ i, x i * y i

/-- The part of `x` orthogonal to `Q`, scaled by `s = (Q, Q)` so that no division appears. -/
def perp (Q x : Fin n → R) : Fin n → R := fun i => form Q Q * x i - form x Q * Q i

theorem form_comm (x y : Fin n → R) : form x y = form y x := by
  simp only [form]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _

/-- The scaled orthogonal part is orthogonal to `Q`. -/
theorem perp_orth (Q x : Fin n → R) : form (perp Q x) Q = 0 := by
  have h : ∑ i, (form Q Q * x i - form x Q * Q i) * Q i
      = form Q Q * ∑ i, x i * Q i - form x Q * ∑ i, Q i * Q i := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  simp only [form, perp] at h ⊢
  rw [h]; ring

/-- **Projection identity.** `s² (x, y) = s (x, Q)(y, Q) + (x⊥, y⊥)`, `s = (Q, Q)`: the charge-line
component of `(x, y)` is `(x, Q)(y, Q)/s`. -/
theorem projection_identity (Q x y : Fin n → R) :
    form Q Q ^ 2 * form x y = form Q Q * form x Q * form y Q + form (perp Q x) (perp Q y) := by
  set s := form Q Q
  set a := form x Q
  set b := form y Q
  have h : ∑ i, (s * x i - a * Q i) * (s * y i - b * Q i)
      = s ^ 2 * ∑ i, x i * y i - s * b * ∑ i, x i * Q i - s * a * ∑ i, y i * Q i
        + a * b * ∑ i, Q i * Q i := by
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hx : ∑ i, x i * Q i = a := rfl
  have hy : ∑ i, y i * Q i = b := rfl
  have hs : ∑ i, Q i * Q i = s := rfl
  change s ^ 2 * form x y = s * a * b + ∑ i, (s * x i - a * Q i) * (s * y i - b * Q i)
  rw [h, hx, hy, hs]; simp only [form]; ring

/-- On basis weights the charge-line component is `Q_i Q_j`, over `s`. -/
theorem form_single_left [DecidableEq (Fin n)] (Q : Fin n → R) (i : Fin n) :
    form (Pi.single i 1) Q = Q i := by
  simp [form, Pi.single_apply]

end General

section Fundamental

/-- `3Q` on `5 = V ⊕ W*`: `(ν, e | c₁, c₂, c₃) = (0, -3 | 1, 1, 1)`. These are the charges
`HyperchargeInputs` forces up to sign. -/
def q5 : Fin 5 → ℤ := ![0, -3, 1, 1, 1]

/-- `2T₃` on the same `5`. -/
def t5 : Fin 5 → ℤ := ![1, -1, 0, 0, 0]

/-- `9 tr(Q²) = 12`, so `tr(Q²) = 4/3` on the `5`. -/
theorem form_q5 : form q5 q5 = 12 := by decide

/-- `4 tr(T₃²) = 2`, so `tr(T₃²) = 1/2` on the `5`. -/
theorem form_t5 : form t5 t5 = 2 := by decide

/-- **`a = 3/4` on the `5`:** the electron–electron charge-line component `Q_e²/tr(Q²)`, cleared of
denominators: `4 (3Q_e)² = 3 · 9 tr(Q²)`. -/
theorem a_on_five : 4 * q5 1 ^ 2 = 3 * form q5 q5 := by decide

/-- **The same form gives the trace ratio `3/8`:** `tr T₃²/tr Q² = 3/8`, i.e.
`8 · 9 · (4 tr T₃²) = 3 · 4 · (9 tr Q²)`. -/
theorem ratio_three_eighths : 8 * 9 * form t5 t5 = 3 * 4 * form q5 q5 := by decide

/-- `3Q` on `V` alone: `(ν, e) = (0, -3)`. -/
def qV : Fin 2 → ℤ := ![0, -3]

/-- **On `V` alone `a = 1`:** `(3Q_e)² = 9 tr_V(Q²)`. -/
theorem a_on_V : qV 1 ^ 2 = form qV qV := by decide

/-- `3Q` on one chiral generation (15 Weyl components). -/
def qGen : Fin 15 → ℤ := ![2, 2, 2, -1, -1, -1, 2, 2, 2, -1, -1, -1, 0, -3, -3]

/-- `2T₃` on one chiral generation. -/
def tGen : Fin 15 → ℤ := ![1, 1, 1, -1, -1, -1, 0, 0, 0, 0, 0, 0, 1, -1, 0]

/-- **On one generation `a = 3/16`:** `16 (3Q_e)² = 3 · 9 tr(Q²)`. -/
theorem a_on_generation : 16 * qGen 13 ^ 2 = 3 * form qGen qGen := by decide

/-- The ratio is `3/8` on one generation too, so `3/8` does not fix the trace domain. -/
theorem ratio_generation : 8 * 9 * form tGen tGen = 3 * 4 * form qGen qGen := by decide

/-- **The domain moves `a`:** `a_V = 1`, `a_5 = 3/4`, `a_gen = 3/16` are pairwise different
(compared as `a · 9 tr(Q²)/(3Q_e)²`: `1 ≠ 3/4 ≠ 3/16` cleared). -/
theorem a_depends_on_domain :
    (qV 1 ^ 2 * form q5 q5 ≠ q5 1 ^ 2 * form qV qV) ∧
    (q5 1 ^ 2 * form qGen qGen ≠ qGen 13 ^ 2 * form q5 q5) := by decide

/-- `2T₃` on `V` alone. -/
def tV : Fin 2 → ℤ := ![1, -1]

/-- **Block generators do not see the domain.** `T₃` lives on the `V` block, so its norm is the same
on `V` and on the `5`: the weak-isospin component of the Cartan factor is domain-independent. -/
theorem t3_norm_domain_independent : form t5 t5 = form tV tV := by decide

/-- A colour Cartan generator (`diag(1, -1, 0)` on the `W*` block, scaled) has the same norm on the `5`
as on the rank-3 block alone, so the colour exponents (catalogue test T2, computed on `W` of rank 3) do
not move when the domain is the `5`. -/
theorem colour_norm_domain_independent :
    form (![0, 0, 1, -1, 0] : Fin 5 → ℤ) ![0, 0, 1, -1, 0]
      = form (![1, -1, 0] : Fin 3 → ℤ) ![1, -1, 0] := by decide

/-- **Only the charge sees the domain.** `Q` spans both blocks, so its norm on the `5` differs from its
norm on `V` (`9 tr Q²`: `12` against `9`); that difference is the whole content of the ruling. -/
theorem charge_norm_domain_dependent : form q5 q5 ≠ form qV qV := by decide

end Fundamental

end QOU.StandardModel.EmExponentTraceForm
