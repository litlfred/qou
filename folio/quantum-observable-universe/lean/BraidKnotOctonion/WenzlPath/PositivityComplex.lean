import Mathlib.Analysis.Complex.Order
import Mathlib.Data.Real.Sqrt
import BraidKnotOctonion.WenzlPath.Positivity

/-!
# Positive Markov traces over the complex numbers (Wenzl 1988, Theorem 3.6(a))

`ℝ ⊂ ℂ` satisfies the hypotheses of `BraidKnotOctonion.WenzlPath.Positivity`. For real `p > 0`, `p ≠ 1`,
and `Q = p²` (Wenzl's `q`), every `η ∈ ℂ` has one Markov trace on `H_∞(Q)` with `tr(e_n) = η`. It is
positive if and only if `η` is real and lies between `1/(1+Q)` and `Q/(1+Q)`, or
`η = a_k(q) = (1 - Q^{k+1}) / ((1 + Q)(1 - Q^k))` for some integer `k ≠ 0`.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeSeparable
open scoped ComplexOrder

/-- `ℝ ⊂ ℂ`. -/
theorem scalars_complex : Scalars Complex.ofRealHom where
  nonneg_iff _ := Complex.zero_le_real
  star_map := Complex.conj_ofReal
  exists_of_star z hz := ⟨z.re, Complex.conj_eq_iff_re.1 hz⟩
  exists_sqrt _ hx := (Real.isSquare_iff.2 hx).imp fun _ h => h.symm

theorem genericUnits_real {p : ℝˣ} (hp : 0 < (p : ℝ)) (h1 : (p : ℝ) ≠ 1) : GenericUnits (p : ℝ) := by
  intro m hm
  rw [rzpow_eq_units p.isUnit, IsUnit.unit_of_val_units, Units.val_zpow_eq_zpow_val]
  exact (sub_ne_zero.2 fun h => (zpow_eq_one_iff_right₀ hp.le h1).not.2 hm h.symm).isUnit

/-- `a_k(q) = (1 - Q^{k+1}) / ((1 + Q)(1 - Q^k))`. -/
theorem coeff_real {p : ℝˣ} (hp : 0 < (p : ℝ)) (h1 : (p : ℝ) ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    coeff (p : ℝ) ((p⁻¹ : ℝˣ) : ℝ) k
      = (1 - ((p : ℝ) ^ 2) ^ (k + 1)) / ((1 + (p : ℝ) ^ 2) * (1 - ((p : ℝ) ^ 2) ^ k)) := by
  have hQ : 0 < (p : ℝ) ^ 2 := by positivity
  have hQ1 : (p : ℝ) ^ 2 ≠ 1 := fun h => h1 ((pow_eq_one_iff_of_nonneg hp.le two_ne_zero).1 h)
  have h2 : 1 - ((p : ℝ) ^ 2) ^ k ≠ 0 :=
    sub_ne_zero.2 fun h => (zpow_eq_one_iff_right₀ hQ.le hQ1).not.2 hk h.symm
  have h3 : 1 + (p : ℝ) ^ 2 ≠ 0 := by positivity
  symm
  rw [eq_coeff_iff p (genericUnits_real hp h1) _ hk]
  have h4 : ((p ^ (2 * k) : ℝˣ) : ℝ) = ((p : ℝ) ^ 2) ^ k := by
    rw [Units.val_zpow_eq_zpow_val, zpow_mul]; rfl
  rw [h4, zpow_add_one₀ hQ.ne']
  linear_combination -div_mul_cancel₀ (1 - ((p : ℝ) ^ 2) ^ k * (p : ℝ) ^ 2) (mul_ne_zero h3 h2)

/-- **Wenzl 1988, Theorem 3.6(a), positivity, over `ℂ`.** -/
theorem positive_iff_complex {p : ℝˣ} (hp : 0 < (p : ℝ)) (h1 : (p : ℝ) ≠ 1)
    {τ : TraceTower ((up Complex.ofRealHom p : ℂˣ) : ℂ) (((up Complex.ofRealHom p)⁻¹ : ℂˣ) : ℂ)}
    {η : ℂ} (hτ : τ.IsMarkov η) : τ.IsPositive scalars_complex ↔
      ∃ y : ℝ, (y : ℂ) = η ∧
        ((min 1 ((p : ℝ) ^ 2) / (1 + (p : ℝ) ^ 2) ≤ y ∧ y ≤ max 1 ((p : ℝ) ^ 2) / (1 + (p : ℝ) ^ 2)) ∨
          ∃ k : ℤ, k ≠ 0 ∧
            y = (1 - ((p : ℝ) ^ 2) ^ (k + 1)) / ((1 + (p : ℝ) ^ 2) * (1 - ((p : ℝ) ^ 2) ^ k))) := by
  have h3 : 0 < 1 + (p : ℝ) ^ 2 := by positivity
  rw [positive_iff scalars_complex hp (genericUnits_real hp h1) hτ]
  refine exists_congr fun y => and_congr Iff.rfl (or_congr ?_ ?_)
  · rw [InInterval, div_le_iff₀ h3, le_div_iff₀ h3]
  · refine exists_congr fun k => and_congr_right fun hk => ?_
    rw [coeff_real hp h1 hk]

end QOU.WenzlPath
