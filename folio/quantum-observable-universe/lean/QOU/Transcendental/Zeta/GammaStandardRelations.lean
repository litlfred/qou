import MathlibExt.GammaRationalRelations
import QOU.Transcendental.Zeta.GammaMultiplication
import QOU.Core.AlgebraicNatCastCpowRat
import QOU.Core.GammaStandardAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral

/-!
# Evaluating Γ-monomials; the standard relations are sound

Archimedean step: T1 gammaMonomialValue

`gammaMonomialValue (m, b) = π^{b/2} ∏ Γ(a)^{m_a} ∈ ℂ` evaluates the exponent data of
`MathlibExt.GammaRationalRelations`. This is the file's one archimedean statement: the
continuation of the factorial `n ↦ n!` to complex index (`Complex.Gamma`, pinned by
Bohr–Mollerup). Everything else here is proved from Mathlib:

* `isAlgebraic_exp_pi_rat_mul_I` and `isAlgebraic_sin_pi_rat` : `e^{πia}` and `sin(πa)` are
  algebraic for `a ∈ ℚ` (roots of unity).
* `gammaMonomialValue_translationRel` : translation evaluates to `a`.
* `gammaMonomialValue_reflectionRel` : reflection evaluates to `1/sin(πa)` (Euler's reflection
  formula, Mathlib `Complex.Gamma_mul_Gamma_one_sub`).
* `gammaMonomialValue_integerRel` : `Γ(n+1) = n!`.
* `gaussMultiplicationFormula` : Gauss's multiplication formula for every `n ≥ 1`, proved in
  `GammaMultiplication` (Bohr–Mollerup, then the identity theorem; Mathlib has only `n = 2`).
* `gammaMonomialValue_multiplicationRel` : the multiplication relation evaluates to
  `2^{(n−1)/2} n^{1/2 − na}`, an algebraic number.
* `isAlgebraic_gammaMonomialValue_of_standardGen` : every standard generator (translation,
  reflection, multiplication, integer) evaluates to an algebraic number.
-/

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational Complex
open scoped Real

noncomputable section

/-- The value `π^{b/2} ∏_a Γ(a)^{m_a}` of a Γ-monomial. -/
def gammaMonomialValue (v : GammaMonomial) : ℂ :=
  (π : ℂ) ^ ((v.2 : ℂ) / 2) * v.1.prod (fun a k => Gamma (a : ℂ) ^ k)

/-- `gammaMonomialValue` is `monoEval` at the pair `(a ↦ Γ(a), π^{1/2})`. -/
theorem gammaMonomialValue_eq_monoEval (v : GammaMonomial) :
    gammaMonomialValue v =
      monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2)) v := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, monoEval]
  congr 1
  rw [cpow_def_of_ne_zero hpi, cpow_def_of_ne_zero hpi, ← Complex.exp_int_mul]
  congr 1
  ring

theorem gamma_ne_zero_of_admissible {a : ℚ} (ha : Admissible a) : Gamma (a : ℂ) ≠ 0 := by
  apply Gamma_ne_zero; intro m hm
  exact ha m (by exact_mod_cast hm)

/-- `e^{π i a}` is a root of unity, hence algebraic, for rational `a`. -/
theorem isAlgebraic_exp_pi_rat_mul_I (a : ℚ) : IsAlgebraic ℚ (exp (π * a * I)) := by
  have hden : 0 < 2 * a.den := by positivity
  refine IsAlgebraic.of_pow (n := 2 * a.den) hden ?_
  have : exp (π * a * I) ^ (2 * a.den) = 1 := by
    rw [← exp_nat_mul]
    have hq : ((2 * a.den : ℕ) : ℂ) * (π * a * I) = (a.num : ℂ) * (2 * π * I) := by
      have h := Rat.mul_den_eq_num a
      have h' : ((a : ℂ) * (a.den : ℂ)) = (a.num : ℂ) := by exact_mod_cast h
      push_cast; linear_combination (2 * π * I) * h'
    rw [hq]; exact exp_int_mul_two_pi_mul_I a.num
  rw [this]; exact isAlgebraic_one

/-- `sin(πa)` is algebraic for rational `a`. -/
theorem isAlgebraic_sin_pi_rat (a : ℚ) : IsAlgebraic ℚ (sin (π * a)) := by
  have hI : IsAlgebraic ℚ I := by
    refine IsAlgebraic.of_pow (n := 2) (by norm_num) ?_
    rw [I_sq]; exact (isAlgebraic_one).neg
  have he := isAlgebraic_exp_pi_rat_mul_I a
  have he' : IsAlgebraic ℚ (exp (-(π * a) * I)) := by
    have : exp (-(π * a) * I) = (exp (π * a * I))⁻¹ := by rw [← exp_neg]; ring_nf
    rw [this]; exact he.inv
  have h2 : IsAlgebraic ℚ ((2 : ℂ)⁻¹) := by
    have : ((2 : ℂ)⁻¹) = algebraMap ℚ ℂ (2⁻¹) := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  rw [sin, div_eq_mul_inv]
  exact (((he'.add he.neg).mul hI).mul h2)

theorem sqrtPi_sq' : ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ 2 = (π : ℂ) := by
  rw [one_div]; exact_mod_cast Complex.cpow_ofNat_inv_pow (π : ℂ) 2

/-- Translation evaluates to `a`. -/
theorem gammaMonomialValue_translationRel {a : ℚ} (ha : Admissible a) :
    gammaMonomialValue (translationRel a) = a := by
  have ha0 : (a : ℂ) ≠ 0 := by
    intro h; exact ha 0 (by simpa using h)
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 : Gamma ((a + 1 : ℚ) : ℂ) ≠ 0 := by
    push_cast; rw [Gamma_add_one _ ha0]; exact mul_ne_zero ha0 hG
  rw [gammaMonomialValue_eq_monoEval, monoEval_translationRel (γ := fun a : ℚ => Gamma (a : ℂ)) a hG1 hG]
  push_cast; rw [Gamma_add_one _ ha0]; field_simp

/-- Reflection evaluates to `1/sin(πa)`. -/
theorem gammaMonomialValue_reflectionRel {a : ℚ} (ha : Admissible a) (h1 : Admissible (1 - a)) :
    gammaMonomialValue (reflectionRel a) = (sin (π * a))⁻¹ := by
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 := gamma_ne_zero_of_admissible h1
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [gammaMonomialValue_eq_monoEval, monoEval_reflectionRel (γ := fun a : ℚ => Gamma (a : ℂ)) a hG hG1,
    sqrtPi_sq']
  push_cast
  rw [Gamma_mul_Gamma_one_sub]
  field_simp

/-- `Γ(n+1) = n!`. -/
theorem gammaMonomialValue_integerRel (n : ℕ) :
    gammaMonomialValue (integerRel n) = n.factorial := by
  rw [gammaMonomialValue_eq_monoEval, monoEval_integerRel (γ := fun a : ℚ => Gamma (a : ℂ))]
  push_cast; rw [← Gamma_nat_eq_factorial]

/-- **Gauss's multiplication formula** (Gauss 1812; e.g. Artin, *The Gamma Function*): for
`n ≥ 1`, `∏_{k<n} Γ(z + k/n) = (2π)^{(n−1)/2} n^{1/2 − nz} Γ(nz)`. Proved below as
`gaussMultiplicationFormula`. -/
def GaussMultiplicationFormula : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ z : ℂ,
    ∏ k ∈ Finset.range n, Gamma (z + k / n) =
      (2 * π) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * z) * Gamma (n * z)

/-- Gauss's multiplication formula holds (proved in `GammaMultiplication`). -/
theorem gaussMultiplicationFormula : GaussMultiplicationFormula :=
  fun n hn z => GammaMultiplication.gauss_multiplication n hn z

/-- The multiplication relation evaluates to `2^{(n−1)/2} n^{1/2 − na}`. -/
theorem gammaMonomialValue_multiplicationRel {n : ℕ} (hn : 1 ≤ n) {a : ℚ}
    (ha : Admissible (n * a)) (hk : ∀ k < n, Admissible (a + k / n)) :
    gammaMonomialValue (multiplicationRel n a) =
      (2 : ℂ) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * a) := by
  have hG := gamma_ne_zero_of_admissible ha
  have hGk : ∀ k < n, Gamma (((a + k / n : ℚ)) : ℂ) ≠ 0 := fun k h =>
    gamma_ne_zero_of_admissible (hk k h)
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [gammaMonomialValue_eq_monoEval,
    monoEval_multiplicationRel (γ := fun a : ℚ => Gamma (a : ℂ)) n a hGk hG]
  have hgm := GammaMultiplication.gauss_multiplication n hn (a : ℂ)
  push_cast at hgm ⊢
  have hG' : Gamma ((n : ℂ) * a) ≠ 0 := by exact_mod_cast hG
  rw [hgm, show (2 * π : ℂ) = ((2 : ℝ) : ℂ) * (π : ℂ) by push_cast; rfl,
    mul_cpow_ofReal_nonneg (by norm_num) Real.pi_pos.le]
  have hs : ((π : ℂ) ^ ((1 : ℂ) / 2)) ≠ 0 := by
    rw [Ne, cpow_eq_zero_iff]; exact fun h => hpi h.1
  have hpw : (π : ℂ) ^ (((n : ℂ) - 1) / 2) ≠ 0 := by
    rw [Ne, cpow_eq_zero_iff]; exact fun h => hpi h.1
  have hz : ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ (-((n : ℤ) - 1)) = ((π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ := by
    rw [← cpow_neg, cpow_def_of_ne_zero hpi, ← Complex.exp_int_mul, cpow_def_of_ne_zero hpi]
    congr 1; push_cast; ring
  rw [hz]
  field_simp
  push_cast
  ring

/-- Every standard generator (translation, reflection, multiplication, integer) evaluates to an
algebraic number: `a`, `1/sin(πa)`, `2^{(n−1)/2} n^{1/2−na}`, `n!`. -/
theorem isAlgebraic_gammaMonomialValue_of_standardGen {v : GammaMonomial} (hv : StandardGen v) :
    IsAlgebraic ℚ (gammaMonomialValue v) := by
  rw [gammaMonomialValue_eq_monoEval]
  refine isAlgebraic_monoEval_of_standardGen (fun a ha => ?_) (fun a ha h1 => ?_)
    (fun n hn a ha hk => ?_) (fun n => ?_) hv
  · rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_translationRel ha]
    have : ((a : ℂ)) = algebraMap ℚ ℂ a := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  · rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_reflectionRel ha h1]
    exact (isAlgebraic_sin_pi_rat a).inv
  · rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_multiplicationRel hn ha hk]
    have h1 := isAlgebraic_natCast_cpow_rat 2 (((n : ℚ) - 1) / 2)
    have h2 := isAlgebraic_natCast_cpow_rat n (1 / 2 - n * a)
    push_cast at h1 h2
    exact h1.mul h2
  · rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_integerRel]
    have : ((n.factorial : ℂ)) = algebraMap ℚ ℂ n.factorial := by simp
    rw [this]; exact isAlgebraic_algebraMap _

end

end QOU.Transcendental.Zeta.GammaStandard
