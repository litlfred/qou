import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic

/-!
# QOU.MassTheory.CrystalNormalisationExponent

Human statement. With symmetric q-integers, [3]_q! = [2]_q[3]_q = q³ + 2q + 2q⁻¹ + q⁻³.
The exponent k = −3 in the proton pin's normaliser q^k·[3]_q! is the **unique** integer for which
q^k·[3]_q! has constant term 1 and no positive powers of q (it lies in 1 + q⁻¹ℤ[q⁻¹]: the
q → ∞ "crystal" normalisation). Then q⁻³[3]_q! = 1 + 2q⁻² + 2q⁻⁴ + q⁻⁶ = Σ_{w∈S₃} q^{−2ℓ(w)},
the Poincaré polynomial of S₃ (k = −ℓ(w₀)).
This characterises k; it does not derive the convention (the mirror q → 0 normalisation gives
k = +3, the bar-invariant one k = 0). Companion: `qfact3_expanded_laurent`
(Observations/SubstrateParameterLocality.lean). No physics input.
-/

namespace QOU.MassTheory.CrystalNormalisationExponent

open LaurentPolynomial

/-- [3]_q! as a Laurent polynomial over ℤ. -/
noncomputable def qfact3 : ℤ[T;T⁻¹] := T 3 + (2 : ℤ) • T 1 + (2 : ℤ) • T (-1) + T (-3)

/-- The coefficient of `q^m` (a Laurent polynomial is a finitely supported function `ℤ → ℤ`). -/
def coeff (p : ℤ[T;T⁻¹]) (m : ℤ) : ℤ := p.coeff m

theorem coeff_add (p r : ℤ[T;T⁻¹]) (m : ℤ) : coeff (p + r) m = coeff p m + coeff r m := rfl

theorem coeff_smul (c : ℤ) (p : ℤ[T;T⁻¹]) (m : ℤ) : coeff (c • p) m = c * coeff p m := rfl

theorem coeff_T (a m : ℤ) : coeff (T a) m = if a = m then 1 else 0 := by
  simp only [coeff, T, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]

/-- Shifting by q^k. -/
theorem shift_qfact3 (k : ℤ) :
    T k * qfact3 = T (k + 3) + (2 : ℤ) • T (k + 1) + (2 : ℤ) • T (k - 1) + T (k - 3) := by
  simp only [qfact3, mul_add, mul_smul_comm, ← T_add, sub_eq_add_neg]

/-- The q → ∞ normalisation: q⁻³[3]_q! is the S₃ Poincaré polynomial in q⁻². -/
theorem crystal_normalised :
    T (-3) * qfact3 = 1 + (2 : ℤ) • T (-2) + (2 : ℤ) • T (-4) + T (-6) := by
  rw [shift_qfact3]; norm_num [T_zero]

/-- Coefficient of q^m in q^k·[3]_q!. -/
theorem coeff_shift (k m : ℤ) :
    coeff (T k * qfact3) m =
      (if k + 3 = m then 1 else 0) + 2 * (if k + 1 = m then 1 else 0)
        + 2 * (if k - 1 = m then 1 else 0) + (if k - 3 = m then 1 else 0) := by
  rw [shift_qfact3, coeff_add, coeff_add, coeff_add, coeff_smul, coeff_smul,
    coeff_T, coeff_T, coeff_T, coeff_T]

/-- **Uniqueness.** If q^k·[3]_q! has no positive powers of q and constant term 1, then k = −3. -/
theorem crystal_exponent_unique (k : ℤ)
    (hpos : ∀ m : ℤ, 0 < m → coeff (T k * qfact3) m = 0)
    (hzero : coeff (T k * qfact3) 0 = 1) : k = -3 := by
  rcases lt_trichotomy (k + 3) 0 with h | h | h
  · -- all four exponents are negative, so the constant term vanishes
    have := hzero
    rw [coeff_shift] at this
    split_ifs at this <;> omega
  · omega
  · -- the top exponent k + 3 is positive and its coefficient is at least 1
    have := hpos (k + 3) h
    rw [coeff_shift] at this
    split_ifs at this <;> omega

/-- And `k = −3` does satisfy both conditions. -/
theorem crystal_exponent_spec :
    (∀ m : ℤ, 0 < m → coeff (T (-3) * qfact3) m = 0) ∧ coeff (T (-3) * qfact3) 0 = 1 := by
  refine ⟨fun m hm => ?_, ?_⟩
  · rw [coeff_shift]; split_ifs <;> omega
  · rw [coeff_shift]; norm_num

end QOU.MassTheory.CrystalNormalisationExponent
