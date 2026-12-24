import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.Tactic.LinearCombination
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
over commutative rings `[CommRing K]` and ordered commutative rings `[CommRing K]
[LinearOrder K] [IsStrictOrderedRing K]` (AGENTS.md §7c, bean qou-8318) via Laurent units
`qCosh u = (u + u⁻¹)·2⁻¹`, `qSinh u = (u − u⁻¹)·2⁻¹`, where `x⁻¹` is `Ring.inverse x`
(the honest inverse whenever `x` is a unit; over a field it is `x⁻¹`, `Ring.inverse_eq_inv'`), and Pell-circle pairs `c² + s² = 1` (zero transcendental imports).

For any Laurent unit `u ∈ Kˣ` (with `2` a unit), the powers `qSinh (u^k)` and `qCosh (u^k)` satisfy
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

/-- Algebraic Laurent bar-even half-sum `(u + u⁻¹) · 2⁻¹` (`Ring.inverse`). -/
noncomputable def qCosh {K : Type*} [CommRing K] (u : K) : K :=
  (u + Ring.inverse u) * Ring.inverse 2

/-- Algebraic Laurent bar-odd half-difference `(u - u⁻¹) · 2⁻¹` (`Ring.inverse`). -/
noncomputable def qSinh {K : Type*} [CommRing K] (u : K) : K :=
  (u - Ring.inverse u) * Ring.inverse 2

section LaurentRing

variable {K : Type*} [CommRing K]

/-- The ring inverse of a unit's ring inverse is the unit back. -/
theorem inverse_inverse_of_isUnit {u : K} (hu : IsUnit u) : Ring.inverse (Ring.inverse u) = u := by
  obtain ⟨v, rfl⟩ := hu
  rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]

/-- **Bar-ODD tower three-term identity.**
`qSinh (a * u) + qSinh (a * u⁻¹) = 2 * qCosh u * qSinh a` for units `a, u` and `2`. -/
theorem reeb_tower_sinh_three_term (a u : K) (ha : IsUnit a) (hu : IsUnit u)
    (h2 : IsUnit (2 : K)) :
    qSinh (a * u) + qSinh (a * Ring.inverse u) = 2 * qCosh u * qSinh a := by
  unfold qSinh qCosh
  have ea := Ring.mul_inverse_cancel _ ha
  have eu := Ring.mul_inverse_cancel _ hu
  have e2 := Ring.mul_inverse_cancel _ h2
  rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev, inverse_inverse_of_isUnit hu]
  · linear_combination (Ring.inverse 2*(a - Ring.inverse a)*(u
      + Ring.inverse u)*(2*Ring.inverse 2 - 1)) * ea
      + (a*Ring.inverse a*Ring.inverse 2*(a - Ring.inverse a)*(u
      + Ring.inverse u)*(2*Ring.inverse 2 - 1)) * eu
      + (-a*u*Ring.inverse a*Ring.inverse u*Ring.inverse 2*(a - Ring.inverse a)*(u
      + Ring.inverse u)) * e2

/-- **Bar-EVEN tower three-term identity.**
`qCosh (a * u) + qCosh (a * u⁻¹) = 2 * qCosh u * qCosh a` for units `a, u` and `2`. -/
theorem reeb_tower_cosh_three_term (a u : K) (ha : IsUnit a) (hu : IsUnit u)
    (h2 : IsUnit (2 : K)) :
    qCosh (a * u) + qCosh (a * Ring.inverse u) = 2 * qCosh u * qCosh a := by
  unfold qCosh
  have ea := Ring.mul_inverse_cancel _ ha
  have eu := Ring.mul_inverse_cancel _ hu
  have e2 := Ring.mul_inverse_cancel _ h2
  rw [Ring.mul_inverse_rev, Ring.mul_inverse_rev, inverse_inverse_of_isUnit hu]
  · linear_combination (Ring.inverse 2*(a + Ring.inverse a)*(u
      + Ring.inverse u)*(2*Ring.inverse 2 - 1)) * ea + (a*Ring.inverse a*Ring.inverse 2*(a
      + Ring.inverse a)*(u + Ring.inverse u)*(2*Ring.inverse 2 - 1)) * eu
      + (-a*u*Ring.inverse a*Ring.inverse u*Ring.inverse 2*(a + Ring.inverse a)*(u
      + Ring.inverse u)) * e2

/-- **The recurrence form** `qSinh (a * u) = 2 * qCosh u * qSinh a - qSinh (a * u⁻¹)`. -/
theorem reeb_tower_sinh_step (a u : K) (ha : IsUnit a) (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    qSinh (a * u) = 2 * qCosh u * qSinh a - qSinh (a * Ring.inverse u) :=
  eq_sub_of_add_eq (reeb_tower_sinh_three_term a u ha hu h2)

/-- The `qCosh` recurrence form (bar-even sector). -/
theorem reeb_tower_cosh_step (a u : K) (ha : IsUnit a) (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    qCosh (a * u) = 2 * qCosh u * qCosh a - qCosh (a * Ring.inverse u) :=
  eq_sub_of_add_eq (reeb_tower_cosh_three_term a u ha hu h2)

/-- **Rotation (`J_ν` / Pell-circle) analogue.** For Pell-circle rotation steps
`sin(a ± θ) = sa * cθ ± ca * sθ`, the same three-term recurrence holds with multiplier `cθ`. -/
theorem reeb_rotation_sin_three_term (ca sa cθ sθ : K) :
    (sa * cθ + ca * sθ) + (sa * cθ - ca * sθ) = 2 * cθ * sa := by
  ring

/-- **The Laurent hyperbola identity:** `qCosh u ^ 2 - qSinh u ^ 2 = 1` for every unit `u`
(with `2` a unit). -/
theorem reeb_growth_hyperbola (u : K) (hu : IsUnit u) (h2 : IsUnit (2 : K)) :
    qCosh u ^ 2 - qSinh u ^ 2 = 1 := by
  unfold qCosh qSinh
  have eu := Ring.mul_inverse_cancel _ hu
  have e2 := Ring.mul_inverse_cancel _ h2
  · linear_combination (1) * eu + (u*Ring.inverse u*(2*Ring.inverse 2 + 1)) * e2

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
theorem reeb_tower_sinh_two_step (a u : K) (ha : IsUnit a) (hu : IsUnit u)
    (h2 : IsUnit (2 : K)) :
    qSinh (a * u ^ 2) + qSinh (a * (Ring.inverse u) ^ 2) = (4 * qCosh u ^ 2 - 2) * qSinh a := by
  have hui : IsUnit (Ring.inverse u) := hu.ringInverse
  have s1 := reeb_tower_sinh_three_term (a * u) u (ha.mul hu) hu h2
  have s2 := reeb_tower_sinh_three_term (a * Ring.inverse u) u (ha.mul hui) hu h2
  have s0 := reeb_tower_sinh_three_term a u ha hu h2
  have eu := Ring.mul_inverse_cancel _ hu
  have h1 : a * u * u = a * u ^ 2 := by ring
  have h2' : a * u * Ring.inverse u = a := by linear_combination a * eu
  have h3 : a * Ring.inverse u * u = a := by linear_combination a * eu
  have h4 : a * Ring.inverse u * Ring.inverse u = a * (Ring.inverse u) ^ 2 := by ring
  rw [h1, h2'] at s1
  rw [h3, h4] at s2
  linear_combination s1 + s2 + 2 * qCosh u * s0

end LaurentRing

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Growth regime (`I_ν`): the Laurent multiplier is `≥ 1` for every positive unit `u`.** -/
theorem reeb_growth_one_le_cosh {u : K} (hu : 0 < u) (hu1 : IsUnit u) (h2 : IsUnit (2 : K)) :
    1 ≤ qCosh u := by
  have eu := Ring.mul_inverse_cancel _ hu1
  have e2 := Ring.mul_inverse_cancel _ h2
  have hiu : 0 < Ring.inverse u :=
    pos_of_mul_pos_right (by rw [eu]; exact one_pos) hu.le
  have hi2 : 0 < Ring.inverse (2 : K) :=
    pos_of_mul_pos_right (by rw [e2]; exact one_pos) zero_le_two
  have hkey : u + Ring.inverse u - 2 = (u - 1) ^ 2 * Ring.inverse u := by
    linear_combination (2 - u) * eu
  have hnn : 0 ≤ (u - 1) ^ 2 * Ring.inverse u := mul_nonneg (sq_nonneg _) hiu.le
  have hge : 2 ≤ u + Ring.inverse u := by linarith
  unfold qCosh
  have : 2 * Ring.inverse (2 : K) ≤ (u + Ring.inverse u) * Ring.inverse 2 :=
    mul_le_mul_of_nonneg_right hge hi2.le
  rwa [e2] at this

/-- **Rotation regime (`J_ν`): any Pell-circle cosine `c² + s² = 1` satisfies `|c| ≤ 1`.** -/
theorem reeb_rotation_abs_cos_le_one {c s : K} (h : c ^ 2 + s ^ 2 = 1) : |c| ≤ 1 := by
  have hsq : c ^ 2 ≤ (1 : K) ^ 2 := by nlinarith [sq_nonneg s]
  have habs : |c| ≤ |(1 : K)| := sq_le_sq.mp hsq
  rwa [abs_one] at habs

end OrderedRing

end QOU.QBeta
