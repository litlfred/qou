import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Push
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-!
# QOU.Core.PolylogArgumentAlgebra — the algebra around the dilogarithm relations

Algebraic lemmas extracted from the polylogarithm family of `QOU/Transcendental/`
(per-theorem transcendental strangler, bean `qou-tnz8`; owner 2026-12-04: "take
'algebraic looking' proofs", and §7e of `skills/local/qou-lean-rules.md`). In their
source files they were stated over `ℝ` or `ℂ`. Nothing in them uses analysis, so they
hold over any commutative ring (the inequalities over any ordered commutative ring),
with each denominator `d` replaced by an explicit inverse `e`, `d · e = 1`. The ℝ-valued
callers instantiate `e := d⁻¹` with `mul_inv_cancel₀`.

What they say, in words:

* **Abel's five-term arguments.** For `x, y` in the open unit interval, `1 − xy > 0`,
  and the two inner arguments `x(1−y)/(1−xy)` and `y(1−x)/(1−xy)` stay in the open
  unit interval, because their complements are `(1−x)/(1−xy)` and `(1−y)/(1−xy)`
  (from `FiveTwoAbelFiveTerm`).
* **The 5₂ cubic's Galois orbit.** If `x³ − 2x² − x + 1 = 0` then `1/(1−x)` and
  `(x−1)/x` are roots too (the order-3 Möbius map `z ↦ (z−1)/z` permutes the roots),
  and for a root with `1 < 2x` and `x < 1` the three reduced arguments `1/(2−x)`,
  `x/(x+1)` and `(1−x)/x` lie strictly between `0` and `1` (from `FiveTwoAbelFiveTerm`).
* **Kashaev index shifts.** Reindexing a finite sum from `Icc (m+1) k` to `Ico m k`
  (from `Clausen`).

The analytic statements they serve (Abel's identity for the Rogers dilogarithm and the
Clausen saddle bounds) stay in
`QOU/Transcendental/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PolylogArgumentAlgebra

/-! ## The Galois orbit of the 5₂ cubic, over a commutative ring -/


section Orbit

variable {R : Type*} [CommRing R]

/-- **Second root.** If `x³ − 2x² − x + 1 = 0` and `u (1 − x) = 1`, then
`u³ − 2u² − u + 1 = 0`: the map `x ↦ 1/(1−x)` permutes the roots. -/
theorem root_of_mul_one_sub_eq_one {x u : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hu : u * (1 - x) = 1) : u ^ 3 - 2 * u ^ 2 - u + 1 = 0 := by
  linear_combination (-u ^ 3) * hx
    + (-(u ^ 3 - 2 * u ^ 2 - u + 1) * (3 + 3 * (u * (1 - x) - 1) + (u * (1 - x) - 1) ^ 2)
      + u ^ 3 * (3 + 3 * (u * (1 - x) - 1) + (u * (1 - x) - 1) ^ 2
        - 2 * (1 - x) * (2 + (u * (1 - x) - 1)) - (1 - x) ^ 2)) * hu

/-- **Third root.** If `x³ − 2x² − x + 1 = 0`, `y x = 1` and `v x = x − 1`, then
`v³ − 2v² − v + 1 = 0`: the map `x ↦ (x−1)/x` permutes the roots. -/
theorem root_of_mul_eq_sub_one {x y v : R} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hy : y * x = 1) (hv : v * x = x - 1) : v ^ 3 - 2 * v ^ 2 - v + 1 = 0 := by
  linear_combination (-y ^ 3) * hx
    + (y ^ 3 * (3 * (x - 1) ^ 2 + 3 * (x - 1) * (v * x - (x - 1)) + (v * x - (x - 1)) ^ 2
        - 2 * x * (2 * (x - 1) + (v * x - (x - 1))) - x ^ 2)) * hv
    + (-(v ^ 3 - 2 * v ^ 2 - v + 1) * (3 + 3 * (y * x - 1) + (y * x - 1) ^ 2)) * hy

end Orbit

/-! ## Abel's five-term arguments, over a commutative ring -/

section FiveTermRing

variable {R : Type*} [CommRing R] {x y e : R}

/-- The left inner argument's complement: if `(1 − xy) e = 1`, then
`1 − x(1−y) e = (1−x) e`, i.e. `1 − x(1−y)/(1−xy) = (1−x)/(1−xy)`. -/
theorem one_sub_inner_left (he : (1 - x * y) * e = 1) :
    1 - x * (1 - y) * e = (1 - x) * e := by
  linear_combination -he

/-- The right inner argument's complement: if `(1 − xy) e = 1`, then
`1 − y(1−x) e = (1−y) e`. -/
theorem one_sub_inner_right (he : (1 - x * y) * e = 1) :
    1 - y * (1 - x) * e = (1 - y) * e := by
  linear_combination -he

end FiveTermRing

section FiveTermOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {x y d e : R}

/-- The inverse of a positive element is positive: `0 < d` and `d e = 1` give `0 < e`. -/
theorem pos_of_mul_eq_one (hd : 0 < d) (he : d * e = 1) : 0 < e := by
  by_contra hc
  push_neg at hc
  nlinarith

/-- `1 − x·y > 0` on the open unit square: the denominator every inner argument
shares. -/
theorem one_sub_mul_pos (hx0 : 0 < x) (hx1 : x < 1) (_hy0 : 0 < y) (hy1 : y < 1) :
    0 < 1 - x * y := by nlinarith

/-- The left inner argument `x(1−y)/(1−xy)` is positive. -/
theorem inner_left_pos (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (he : (1 - x * y) * e = 1) : 0 < x * (1 - y) * e :=
  mul_pos (mul_pos hx0 (by linarith)) (pos_of_mul_eq_one (one_sub_mul_pos hx0 hx1 hy0 hy1) he)

/-- The left inner argument is below `1`. -/
theorem inner_left_lt_one (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (he : (1 - x * y) * e = 1) : x * (1 - y) * e < 1 := by
  have hpos := pos_of_mul_eq_one (one_sub_mul_pos hx0 hx1 hy0 hy1) he
  have h := one_sub_inner_left (x := x) (y := y) he
  have : 0 < (1 - x) * e := mul_pos (by linarith) hpos
  linarith

/-- The right inner argument `y(1−x)/(1−xy)` is positive. -/
theorem inner_right_pos (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (he : (1 - x * y) * e = 1) : 0 < y * (1 - x) * e :=
  mul_pos (mul_pos hy0 (by linarith)) (pos_of_mul_eq_one (one_sub_mul_pos hx0 hx1 hy0 hy1) he)

/-- The right inner argument is below `1`. -/
theorem inner_right_lt_one (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (he : (1 - x * y) * e = 1) : y * (1 - x) * e < 1 := by
  have hpos := pos_of_mul_eq_one (one_sub_mul_pos hx0 hx1 hy0 hy1) he
  have h := one_sub_inner_right (x := x) (y := y) he
  have : 0 < (1 - y) * e := mul_pos (by linarith) hpos
  linarith

/-- For `1 < 2x` and `x < 1`, the three reduced arguments `1/(2−x)`, `x/(x+1)` and
`(1−x)/x` lie strictly between `0` and `1`; each denominator is given with its inverse.
The bound `1 < 2x` is needed for the third. -/
theorem root_bounds {e₁ e₂ e₃ : R} (h2x : 1 < 2 * x) (hhi : x < 1)
    (h₁ : (2 - x) * e₁ = 1) (h₂ : (x + 1) * e₂ = 1) (h₃ : x * e₃ = 1) :
    (0 < e₁ ∧ e₁ < 1) ∧ (0 < x * e₂ ∧ x * e₂ < 1)
      ∧ (0 < (1 - x) * e₃ ∧ (1 - x) * e₃ < 1) := by
  have hx0 : 0 < x := by linarith
  have p₁ := pos_of_mul_eq_one (by linarith : (0 : R) < 2 - x) h₁
  have p₂ := pos_of_mul_eq_one (by linarith : (0 : R) < x + 1) h₂
  have p₃ := pos_of_mul_eq_one hx0 h₃
  refine ⟨⟨p₁, ?_⟩, ⟨mul_pos hx0 p₂, ?_⟩, ⟨mul_pos (by linarith) p₃, ?_⟩⟩
  · nlinarith [mul_pos (by linarith : (0 : R) < 1 - x) p₁]
  · nlinarith
  · nlinarith [mul_pos (by linarith : (0 : R) < 2 * x - 1) p₃]

end FiveTermOrdered

/-! ## Kashaev index shifts, over an additive commutative group -/

section IndexShift

variable {M : Type*} [AddCommGroup M]

/-- Shifting a sum from the Kashaev index set `Icc (m+1) k` to `Ico m k`. -/
theorem sum_Icc_succ_eq_sum_Ico (g : ℕ → M) (m k : ℕ) :
    ∑ j ∈ Finset.Icc (m + 1) k, g j = ∑ i ∈ Finset.Ico m k, g (i + 1) := by
  rw [← Finset.Ico_add_one_right_eq_Icc,
    show Finset.Ico (m + 1) (k + 1)
      = Finset.map ⟨fun i => i + 1, fun a b h => by simpa using h⟩ (Finset.Ico m k)
      from ?_,
    Finset.sum_map]
  · rfl
  · ext x
    simp only [Finset.mem_Ico, Finset.mem_map, Function.Embedding.coeFn_mk]
    constructor
    · intro hx
      exact ⟨x - 1, by omega, by omega⟩
    · rintro ⟨y, hy, rfl⟩
      omega

/-- For `m ≤ k`: `Σ_{Ico m k} g = g m + Σ_{Icc (m+1) k} g − g k`. -/
theorem sum_Ico_eq_add_sum_Icc_sub (g : ℕ → M) {m k : ℕ} (hmk : m ≤ k) :
    ∑ i ∈ Finset.Ico m k, g i
      = g m + (∑ j ∈ Finset.Icc (m + 1) k, g j) - g k := by
  rcases eq_or_lt_of_le hmk with rfl | hlt
  · simp
  · have h1 : Finset.Ico m k = insert m (Finset.Ico (m + 1) k) := by
      ext x
      simp only [Finset.mem_Ico, Finset.mem_insert]
      omega
    have h2 : Finset.Icc (m + 1) k = insert k (Finset.Ico (m + 1) k) := by
      rw [← Finset.Ico_add_one_right_eq_Icc, ← Finset.insert_Ico_right_eq_Ico_add_one (by omega)]
    rw [h1, Finset.sum_insert (by simp), h2, Finset.sum_insert (by simp)]
    abel

end IndexShift

end QOU.Core.PolylogArgumentAlgebra
