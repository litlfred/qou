import Mathlib.Algebra.Order.Field.Basic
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
hold over any field (the inequalities over any ordered field), and the source files
re-export them under their old names.

What they say, in words:

* **Abel's five-term arguments.** For `x, y` in the open unit interval, `1 − xy > 0`,
  and the two inner arguments `x(1−y)/(1−xy)` and `y(1−x)/(1−xy)` stay in the open
  unit interval, because their complements are `(1−x)/(1−xy)` and `(1−y)/(1−xy)`
  (from `FiveTwoAbelFiveTerm`).
* **The 5₂ cubic's Galois orbit.** If `x³ − 2x² − x + 1 = 0` then `1/(1−x)` and
  `(x−1)/x` are roots too (the order-3 Möbius map `z ↦ (z−1)/z` permutes the roots),
  and for a root in `(1/2, 1)` the three reduced arguments `1/(2−x)`, `x/(x+1)` and
  `(1−x)/x` lie in `(0,1)` (from `FiveTwoAbelFiveTerm`).
* **Bloch–Wigner five-term arguments.** For `x, y ∉ {0, 1}` with `x ≠ y`, the
  arguments `y/x`, `(1−x⁻¹)/(1−y⁻¹)` and `(1−x)/(1−y)` of the five-term relation avoid
  `0` and `1` (from `BlochWignerFiveTermInstance`).
* **Base ring.** The cubic orbit holds over any commutative ring
  (`root_of_mul_one_sub_eq_one`, `root_of_mul_eq_sub_one`) and the index shifts over any
  additive group. The other statements are about quotients `a/b`, so they sit in one
  `[Field K]` section, with no `field_simp`: each proof is a `linear_combination` over
  `b · b⁻¹ = 1`.
* **Kashaev index shifts.** Reindexing a finite sum from `Icc (m+1) k` to `Ico m k`
  (from `Clausen`).

The analytic statements they serve (Abel's identity for the Rogers dilogarithm, the
Bloch–Wigner five-term relation, the Clausen saddle bounds) stay in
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

/-! ## Statements about quotients, over a field

One `[Field K]` binder for the whole section. The ℝ- and ℂ-valued callers in
`QOU/Transcendental/` use these under their old names. -/

section FieldForms

variable {K : Type*} [Field K]

/-! ### Bloch–Wigner five-term arguments -/

section BlochWignerArgs

variable {x y : K} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

set_option linter.unusedSectionVars false in
/-- `(1 − x⁻¹)/(1 − y⁻¹) = (1−x)y/((1−y)x)`. -/
theorem f4_eq : (1 - x⁻¹) / (1 - y⁻¹) = (1 - x) * y / ((1 - y) * x) := by
  have hB : (1 : K) - y⁻¹ ≠ 0 := sub_ne_zero.2 fun h => hy1 (by
    rw [← inv_inv y, ← h, inv_one])
  have hD : (1 - y) * x ≠ 0 := mul_ne_zero (sub_ne_zero.2 (Ne.symm hy1)) hx0
  rw [div_eq_div_iff hB hD]
  linear_combination (-(1 - y)) * mul_inv_cancel₀ hx0 + (1 - x) * mul_inv_cancel₀ hy0

set_option linter.unusedSectionVars false in
/-- `1 − (1−x)y/((1−y)x) = (x−y)/((1−y)x)`. -/
theorem one_sub_f4 : 1 - (1 - x) * y / ((1 - y) * x) = (x - y) / ((1 - y) * x) := by
  have hD : (1 - y) * x ≠ 0 := mul_ne_zero (sub_ne_zero.2 (Ne.symm hy1)) hx0
  rw [div_eq_mul_inv, div_eq_mul_inv]
  linear_combination -(mul_inv_cancel₀ hD)

/-- The three non-trivial arguments of the five-term relation avoid `0` and `1`. -/
theorem args_ok :
    (y / x ≠ 0 ∧ y / x ≠ 1) ∧
    ((1 - x⁻¹) / (1 - y⁻¹) ≠ 0 ∧ (1 - x⁻¹) / (1 - y⁻¹) ≠ 1) ∧
    ((1 - x) / (1 - y) ≠ 0 ∧ (1 - x) / (1 - y) ≠ 1) := by
  have hA : (1 : K) - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  have hB : (1 : K) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hZ : x - y ≠ 0 := sub_ne_zero.2 hxy
  refine ⟨⟨div_ne_zero hy0 hx0, ?_⟩, ⟨?_, ?_⟩, ⟨div_ne_zero hA hB, ?_⟩⟩
  · intro h; rw [div_eq_one_iff_eq hx0] at h; exact hxy h.symm
  · rw [f4_eq hx0 hx1 hy0 hy1 hxy]; exact div_ne_zero (mul_ne_zero hA hy0) (mul_ne_zero hB hx0)
  · intro h
    have h2 := one_sub_f4 hx0 hx1 hy0 hy1 hxy
    rw [← f4_eq hx0 hx1 hy0 hy1 hxy, h, sub_self] at h2
    exact div_ne_zero hZ (mul_ne_zero hB hx0) h2.symm
  · intro h; rw [div_eq_one_iff_eq hB] at h; exact hxy (by linear_combination -h)

end BlochWignerArgs

/-! ### Abel's five-term arguments -/

section FiveTerm

variable {x y : K}

/-- The left inner argument's complement: `1 − x(1−y)/(1−xy) = (1−x)/(1−xy)`. -/
theorem one_sub_inner_left (hd : 1 - x * y ≠ 0) :
    1 - x * (1 - y) / (1 - x * y) = (1 - x) / (1 - x * y) := by
  rw [div_eq_mul_inv, div_eq_mul_inv]
  linear_combination -(mul_inv_cancel₀ hd)

/-- The right inner argument's complement: `1 − y(1−x)/(1−xy) = (1−y)/(1−xy)`. -/
theorem one_sub_inner_right (hd : 1 - x * y ≠ 0) :
    1 - y * (1 - x) / (1 - x * y) = (1 - y) / (1 - x * y) := by
  rw [div_eq_mul_inv, div_eq_mul_inv]
  linear_combination -(mul_inv_cancel₀ hd)

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- `1 − x·y > 0` on the open unit square: the denominator every inner argument
shares. -/
theorem one_sub_mul_pos (hx0 : 0 < x) (hx1 : x < 1) (_hy0 : 0 < y) (hy1 : y < 1) :
    0 < 1 - x * y := by nlinarith

/-- The left inner argument is positive. -/
theorem inner_left_pos (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    0 < x * (1 - y) / (1 - x * y) :=
  div_pos (mul_pos hx0 (by linarith)) (one_sub_mul_pos hx0 hx1 hy0 hy1)

/-- The left inner argument is below `1`. -/
theorem inner_left_lt_one (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    x * (1 - y) / (1 - x * y) < 1 := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  have h := one_sub_inner_left (x := x) (y := y) (ne_of_gt hd)
  have : 0 < (1 - x) / (1 - x * y) := div_pos (by linarith) hd
  linarith

/-- The right inner argument is positive. -/
theorem inner_right_pos (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    0 < y * (1 - x) / (1 - x * y) :=
  div_pos (mul_pos hy0 (by linarith)) (one_sub_mul_pos hx0 hx1 hy0 hy1)

/-- The right inner argument is below `1`. -/
theorem inner_right_lt_one (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    y * (1 - x) / (1 - x * y) < 1 := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  have h := one_sub_inner_right (x := x) (y := y) (ne_of_gt hd)
  have : 0 < (1 - y) / (1 - x * y) := div_pos (by linarith) hd
  linarith

/-- For `1/2 < x < 1`, the three reduced arguments `1/(2−x)`, `x/(x+1)` and
`(1−x)/x` lie in `(0,1)`. The bound `1/2 < x` is needed for the third. -/
theorem root_bounds (hlo : 1 / 2 < x) (hhi : x < 1) :
    (0 < 1 / (2 - x) ∧ 1 / (2 - x) < 1) ∧ (0 < x / (x + 1) ∧ x / (x + 1) < 1)
      ∧ (0 < (1 - x) / x ∧ (1 - x) / x < 1) := by
  have hx0 : (0 : K) < x := by linarith [show (0 : K) < 1 / 2 by norm_num]
  have h2 : (0 : K) < 2 - x := by linarith
  have h1 : (0 : K) < x + 1 := by linarith
  have h1x : (0 : K) < 1 - x := by linarith
  refine ⟨⟨div_pos one_pos h2, ?_⟩, ⟨div_pos hx0 h1, ?_⟩, ⟨div_pos h1x hx0, ?_⟩⟩
  · rw [div_lt_one h2]; linarith
  · rw [div_lt_one h1]; linarith
  · rw [div_lt_one hx0]; linarith [show (1 : K) = 2 * (1 / 2) by norm_num]

/-- The second root of the 5₂ cubic, `1/(1−x)`, for a root below `1`. -/
theorem root_inv_one_sub (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) (hhi : x < 1) :
    (1 / (1 - x)) ^ 3 - 2 * (1 / (1 - x)) ^ 2 - (1 / (1 - x)) + 1 = 0 :=
  root_of_mul_one_sub_eq_one hx (one_div_mul_cancel (ne_of_gt (by linarith)))

/-- The third root of the 5₂ cubic, `(x−1)/x`, for a root above `1/2`. -/
theorem root_sub_div (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) (hlo : 1 / 2 < x) :
    ((x - 1) / x) ^ 3 - 2 * ((x - 1) / x) ^ 2 - ((x - 1) / x) + 1 = 0 := by
  have h0 : x ≠ 0 := ne_of_gt (by linarith [show (0 : K) < 1 / 2 by norm_num])
  exact root_of_mul_eq_sub_one hx (inv_mul_cancel₀ h0) (div_mul_cancel₀ _ h0)

end FiveTerm

end FieldForms

/-! ## Kashaev index shifts, over an additive commutative group -/

section IndexShift

variable {M : Type*} [AddCommGroup M]

/-- Shifting a sum from the Kashaev index set `Icc (m+1) k` to `Ico m k`. -/
theorem sum_Icc_succ_eq_sum_Ico (g : ℕ → M) (m k : ℕ) :
    ∑ j ∈ Finset.Icc (m + 1) k, g j = ∑ i ∈ Finset.Ico m k, g (i + 1) := by
  rw [← Nat.Ico_succ_right,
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
      rw [← Nat.Ico_succ_right, Nat.Ico_succ_right_eq_insert_Ico (by omega)]
    rw [h1, Finset.sum_insert (by simp), h2, Finset.sum_insert (by simp)]
    abel

end IndexShift

end QOU.Core.PolylogArgumentAlgebra
