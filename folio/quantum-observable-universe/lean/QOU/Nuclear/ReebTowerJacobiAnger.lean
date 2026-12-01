import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-
Copyright (c) 2026 litlfred. All rights reserved.
-/

set_option autoImplicit false

/-!
# The Reeb tower three-term recurrence and the rotation/growth = `J_ν`/`I_ν` split

The bar-graded Jacobi–Anger backbone of the Q_β `c_3` residue-A program, formulated
purely over generic fields `[Field K]` and ordered fields `[Field K] [LinearOrder K]
[IsStrictOrderedRing K]` via Laurent units `qCosh u = (u + u⁻¹)/2`,
`qSinh u = (u − u⁻¹)/2`, and Pell-circle pairs `c² + s² = 1` (zero transcendental imports).

For any nonzero Laurent unit `u ∈ Kˣ`, the powers `qSinh (u^k)` and `qCosh (u^k)` satisfy
the constant-coefficient three-term recurrence

    qSinh (a · u) + qSinh (a · u⁻¹) = 2 · qCosh u · qSinh a,

which is simultaneously:

* the **Chebyshev `U`** recurrence (`qSinh(u^k)/qSinh(u) = U_{k−1}(qCosh u)`), i.e. the
  `SU_q(2)` character recursion in the growth regime;
* the algebraic backbone of the **Bessel / q-Bessel three-term contiguity**; and
* the **constant-coefficient kernel** that the C-finite degeneration of the
  `c_k` ladder (#1839; `QOU/Nuclear/RationalCoeffRecurrence.lean`,
  `MathlibExt/QBesselContiguityRecurrence.lean`) collapses to.

**Rotation/growth = Pell circle vs Laurent hyperbola.** The *same* three-term operator
`p_{k+1} = 2t·p_k − p_{k−1}` governs Pell-circle rotation pairs `(c, s)` with `c² + s² = 1`
(bounded multiplier `|c| ≤ 1`) and positive Laurent units `u > 0` with `qCosh² − qSinh² = 1`
(growth multiplier `qCosh u ≥ 1`).
-/

namespace QOU.QBeta

/-- Algebraic Laurent bar-even half-sum `(u + u⁻¹) / 2`. -/
def qCosh {K : Type*} [Field K] (u : K) : K := (u + u⁻¹) / 2

/-- Algebraic Laurent bar-odd half-difference `(u - u⁻¹) / 2`. -/
def qSinh {K : Type*} [Field K] (u : K) : K := (u - u⁻¹) / 2

section LaurentField

variable {K : Type*} [Field K] [CharZero K]

/-- **Bar-ODD tower three-term identity.**
`qSinh (a * u) + qSinh (a * u⁻¹) = 2 * qCosh u * qSinh a` for nonzero `a, u`. -/
theorem reeb_tower_sinh_three_term (a u : K) (ha : a ≠ 0) (hu : u ≠ 0) :
    qSinh (a * u) + qSinh (a * u⁻¹) = 2 * qCosh u * qSinh a := by
  have h2 : (2 : K) ≠ 0 := by norm_num
  unfold qSinh qCosh
  apply mul_left_cancel₀ h2
  rw [mul_add, mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2,
    show 2 * (2 * ((u + u⁻¹) / 2) * ((a - a⁻¹) / 2)) =
      (2 * ((u + u⁻¹) / 2)) * (2 * ((a - a⁻¹) / 2)) by ring,
    mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2]
  field_simp
  ring

/-- **Bar-EVEN tower three-term identity.**
`qCosh (a * u) + qCosh (a * u⁻¹) = 2 * qCosh u * qCosh a` for nonzero `a, u`. -/
theorem reeb_tower_cosh_three_term (a u : K) (ha : a ≠ 0) (hu : u ≠ 0) :
    qCosh (a * u) + qCosh (a * u⁻¹) = 2 * qCosh u * qCosh a := by
  have h2 : (2 : K) ≠ 0 := by norm_num
  unfold qCosh
  apply mul_left_cancel₀ h2
  rw [mul_add, mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2,
    show 2 * (2 * ((u + u⁻¹) / 2) * ((a + a⁻¹) / 2)) =
      (2 * ((u + u⁻¹) / 2)) * (2 * ((a + a⁻¹) / 2)) by ring,
    mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2]
  field_simp
  ring

/-- **The recurrence form** `qSinh (a * u) = 2 * qCosh u * qSinh a - qSinh (a * u⁻¹)`. -/
theorem reeb_tower_sinh_step (a u : K) (ha : a ≠ 0) (hu : u ≠ 0) :
    qSinh (a * u) = 2 * qCosh u * qSinh a - qSinh (a * u⁻¹) := by
  have h := reeb_tower_sinh_three_term a u ha hu
  exact eq_sub_of_add_eq h

/-- The `qCosh` recurrence form (bar-even sector). -/
theorem reeb_tower_cosh_step (a u : K) (ha : a ≠ 0) (hu : u ≠ 0) :
    qCosh (a * u) = 2 * qCosh u * qCosh a - qCosh (a * u⁻¹) := by
  have h := reeb_tower_cosh_three_term a u ha hu
  exact eq_sub_of_add_eq h

omit [CharZero K] in
/-- **Rotation (`J_ν` / Pell-circle) analogue.** For Pell-circle rotation steps
`sin(a ± θ) = sa * cθ ± ca * sθ`, the same three-term recurrence holds with multiplier `cθ`. -/
theorem reeb_rotation_sin_three_term (ca sa cθ sθ : K) :
    (sa * cθ + ca * sθ) + (sa * cθ - ca * sθ) = 2 * cθ * sa := by
  ring

/-- **The Laurent hyperbola identity:** `qCosh u ^ 2 - qSinh u ^ 2 = 1` for every `u ≠ 0`. -/
theorem reeb_growth_hyperbola (u : K) (hu : u ≠ 0) :
    qCosh u ^ 2 - qSinh u ^ 2 = 1 := by
  have h2 : (2 : K) ≠ 0 := by norm_num
  have h4 : (4 : K) ≠ 0 := by norm_num
  unfold qCosh qSinh
  apply mul_left_cancel₀ h4
  calc 4 * (((u + u⁻¹) / 2) ^ 2 - ((u - u⁻¹) / 2) ^ 2)
      = (2 * ((u + u⁻¹) / 2)) ^ 2 - (2 * ((u - u⁻¹) / 2)) ^ 2 := by ring
    _ = (u + u⁻¹) ^ 2 - (u - u⁻¹) ^ 2 := by rw [mul_div_cancel₀ _ h2, mul_div_cancel₀ _ h2]
    _ = 4 * (u * u⁻¹) := by ring
    _ = 4 * 1 := by rw [mul_inv_cancel₀ hu]

omit [CharZero K] in
/-- **Pell-circle multiplication preserves `c² + s² = 1`** (Brahmagupta–Fibonacci identity). -/
theorem reeb_rotation_circle (ca sa cθ sθ : K)
    (ha : ca ^ 2 + sa ^ 2 = 1) (hθ : cθ ^ 2 + sθ ^ 2 = 1) :
    (ca * cθ - sa * sθ) ^ 2 + (sa * cθ + ca * sθ) ^ 2 = 1 := by
  calc (ca * cθ - sa * sθ) ^ 2 + (sa * cθ + ca * sθ) ^ 2
      = (ca ^ 2 + sa ^ 2) * (cθ ^ 2 + sθ ^ 2) := by ring
    _ = 1 * 1 := by rw [ha, hθ]
    _ = 1 := by ring

/-- **Parity-preserving two-step odd-tower recurrence (`t886`).** Stepping by `u ^ 2`
preserves order parity in the odd tower:
`qSinh (a * u ^ 2) + qSinh (a * (u⁻¹) ^ 2) = (4 * qCosh u ^ 2 - 2) * qSinh a`. -/
theorem reeb_tower_sinh_two_step (a u : K) (ha : a ≠ 0) (hu : u ≠ 0) :
    qSinh (a * u ^ 2) + qSinh (a * (u⁻¹) ^ 2) = (4 * qCosh u ^ 2 - 2) * qSinh a := by
  have hau : a * u ≠ 0 := mul_ne_zero ha hu
  have haui : a * u⁻¹ ≠ 0 := mul_ne_zero ha (inv_ne_zero hu)
  have s1 := reeb_tower_sinh_three_term (a * u) u hau hu
  have s2 := reeb_tower_sinh_three_term (a * u⁻¹) u haui hu
  have s0 := reeb_tower_sinh_three_term a u ha hu
  have h1 : a * u * u = a * u ^ 2 := by ring
  have h2 : a * u * u⁻¹ = a := by field_simp
  have h3 : a * u⁻¹ * u = a := by field_simp
  have h4 : a * u⁻¹ * u⁻¹ = a * (u⁻¹) ^ 2 := by ring
  rw [h1, h2] at s1
  rw [h3, h4] at s2
  calc qSinh (a * u ^ 2) + qSinh (a * (u⁻¹) ^ 2)
      = (qSinh (a * u ^ 2) + qSinh a) + (qSinh a + qSinh (a * (u⁻¹) ^ 2)) - 2 * qSinh a := by ring
    _ = 2 * qCosh u * qSinh (a * u) + 2 * qCosh u * qSinh (a * u⁻¹) - 2 * qSinh a := by
          rw [s1, s2]
    _ = 2 * qCosh u * (qSinh (a * u) + qSinh (a * u⁻¹)) - 2 * qSinh a := by ring
    _ = 2 * qCosh u * (2 * qCosh u * qSinh a) - 2 * qSinh a := by rw [s0]
    _ = (4 * qCosh u ^ 2 - 2) * qSinh a := by ring

end LaurentField

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Growth regime (`I_ν`): the Laurent multiplier is `≥ 1` for every `u > 0`.** -/
theorem reeb_growth_one_le_cosh {u : K} (hu : 0 < u) : 1 ≤ qCosh u := by
  unfold qCosh
  rw [le_div_iff₀ (by norm_num : (0 : K) < 2)]
  have h : u + u⁻¹ - 2 = (u - 1) ^ 2 / u := by field_simp; ring
  have hnn : 0 ≤ (u - 1) ^ 2 / u := div_nonneg (sq_nonneg _) hu.le
  linarith

/-- **Rotation regime (`J_ν`): any Pell-circle cosine `c² + s² = 1` satisfies `|c| ≤ 1`.** -/
theorem reeb_rotation_abs_cos_le_one {c s : K} (h : c ^ 2 + s ^ 2 = 1) : |c| ≤ 1 := by
  have hsq : c ^ 2 ≤ (1 : K) ^ 2 := by nlinarith [sq_nonneg s]
  have habs : |c| ≤ |(1 : K)| := sq_le_sq.mp hsq
  rwa [abs_one] at habs

end OrderedField

end QOU.QBeta
