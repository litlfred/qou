import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.Defs

/-!
# A2 finish (2): tracial functionals on an algebra with matrix units

Let `A` be any ring carrying a full system of matrix units `e i j` (`i j : n`, `n` finite):
`e i j * e k l = if j = k then e i l else 0` and `∑ i, e i i = 1`. A tracial additive map
`φ : A →+ M` (`φ (a * b) = φ (b * a)`) is then determined by the corner `e i₀ i₀ A e i₀ i₀`:

* `tracial_eq_sum_corner`: `φ a = ∑ i, φ (e i₀ i * a * e i i₀)`;
* `card_smul_corner_unit`: `Fintype.card n • φ (e i₀ i₀) = φ 1`.

On `End(W)` with its standard units, `e i₀ i * a * e i i₀ = a i i • e i₀ i₀`, and the first
line is the classification `φ = φ(E₀₀) · trace` already proved in
`QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace`; the second gives the
sector state `tr / dim W` when `dim W` is a unit. Here no basis, no scalar ring and no
linearity are used: the statement is about the relations alone. No measured value.
-/

namespace QOU.Nuclear.NPSectorTracialState

variable {A M : Type*} [Ring A] [AddCommGroup M] {n : Type*} [Fintype n] [DecidableEq n]
  (e : n → n → A) (he : ∀ i j k l, e i j * e k l = if j = k then e i l else 0)
  (h1 : ∑ i, e i i = 1) (φ : A →+ M) (hφ : ∀ a b, φ (a * b) = φ (b * a))
include he

omit [Fintype n] in
/-- A diagonal unit factors through the corner: `e i i = e i i₀ * e i₀ i`. -/
theorem diag_factor (i i0 : n) : e i i = e i i0 * e i0 i := by
  rw [he, if_pos rfl]

include hφ

omit [Fintype n] in
/-- `φ (e i i * a)` only sees the corner `e i₀ i₀ A e i₀ i₀`. -/
theorem diag_mul_corner (i i0 : n) (a : A) :
    φ (e i i * a) = φ (e i0 i * a * e i i0) := by
  rw [diag_factor e he i i0, mul_assoc, hφ, mul_assoc]

include h1

/-- **Classification.** A tracial additive map is the sum of its corner values. -/
theorem tracial_eq_sum_corner (i0 : n) (a : A) :
    φ a = ∑ i, φ (e i0 i * a * e i i0) := by
  conv_lhs => rw [← one_mul a, ← h1, Finset.sum_mul, map_sum]
  exact Finset.sum_congr rfl fun i _ => diag_mul_corner e he φ hφ i i0 a

/-- **Unital normalisation.** `φ 1 = (card n) • φ (e i₀ i₀)`; so `φ 1 = 1` forces
`φ (e i₀ i₀) = 1 / dim` whenever the dimension is a unit (the sector state `tr / dim W`). -/
theorem card_smul_corner_unit (i0 : n) : Fintype.card n • φ (e i0 i0) = φ 1 := by
  rw [tracial_eq_sum_corner e he h1 φ hφ i0 1, Finset.card_univ.symm, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [mul_one, he, if_pos rfl]

end QOU.Nuclear.NPSectorTracialState
