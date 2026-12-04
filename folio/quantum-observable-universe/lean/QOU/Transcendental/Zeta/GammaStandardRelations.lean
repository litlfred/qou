import MathlibExt.GammaRationalRelations
import QOU.Transcendental.Zeta.GammaMultiplication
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

open QOU.MathlibExt.GammaRational Complex
open scoped Real

noncomputable section

/-- The value `π^{b/2} ∏_a Γ(a)^{m_a}` of a Γ-monomial. -/
def gammaMonomialValue (v : GammaMonomial) : ℂ :=
  (π : ℂ) ^ ((v.2 : ℂ) / 2) * v.1.prod (fun a k => Gamma (a : ℂ) ^ k)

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

theorem prod_single_add {a c : ℚ} (k l : ℤ) (ha : Gamma (a : ℂ) ≠ 0) (hc : Gamma (c : ℂ) ≠ 0) :
    (Finsupp.single a k + Finsupp.single c l).prod (fun x k => Gamma (x : ℂ) ^ k) =
      Gamma (a : ℂ) ^ k * Gamma (c : ℂ) ^ l := by
  rw [Finsupp.prod_add_index]
  · simp
  · intro x _; simp
  · intro x hx b₁ b₂
    have hx' : x = a ∨ x = c := by
      rcases Finset.mem_union.mp hx with h | h
      · left; exact Finset.mem_singleton.mp (Finsupp.support_single_subset h)
      · right; exact Finset.mem_singleton.mp (Finsupp.support_single_subset h)
    rcases hx' with rfl | rfl
    · exact zpow_add₀ ha _ _
    · exact zpow_add₀ hc _ _

/-- Translation evaluates to `a`. -/
theorem gammaMonomialValue_translationRel {a : ℚ} (ha : Admissible a) :
    gammaMonomialValue (translationRel a) = a := by
  have ha0 : (a : ℂ) ≠ 0 := by
    intro h; exact ha 0 (by simpa using h)
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 : Gamma ((a + 1 : ℚ) : ℂ) ≠ 0 := by
    push_cast; rw [Gamma_add_one _ ha0]; exact mul_ne_zero ha0 hG
  simp only [gammaMonomialValue, translationRel, Int.cast_zero, zero_div, cpow_zero, one_mul]
  rw [prod_single_add 1 (-1) hG1 hG]
  push_cast; rw [Gamma_add_one _ ha0]; field_simp

/-- Reflection evaluates to `1/sin(πa)`. -/
theorem gammaMonomialValue_reflectionRel {a : ℚ} (ha : Admissible a) (h1 : Admissible (1 - a)) :
    gammaMonomialValue (reflectionRel a) = (sin (π * a))⁻¹ := by
  have hG := gamma_ne_zero_of_admissible ha
  have hG1 := gamma_ne_zero_of_admissible h1
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, reflectionRel]
  rw [prod_single_add 1 1 hG hG1]
  have : ((((-2 : ℤ) : ℂ)) / 2) = -1 := by push_cast; ring
  rw [this, cpow_neg_one, zpow_one, zpow_one]
  push_cast
  rw [Gamma_mul_Gamma_one_sub]
  field_simp

/-- `Γ(n+1) = n!`. -/
theorem gammaMonomialValue_integerRel (n : ℕ) :
    gammaMonomialValue (integerRel n) = n.factorial := by
  simp only [gammaMonomialValue, integerRel, Int.cast_zero, zero_div, cpow_zero, one_mul]
  rw [Finsupp.prod_single_index (by simp)]
  push_cast; rw [zpow_one, Gamma_nat_eq_factorial]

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

/-- `∏`-evaluation of `∑_{k<m} [b_k]` when every `Γ(b_k) ≠ 0`. -/
theorem prod_sum_single (b : ℕ → ℚ) (m : ℕ) (hb : ∀ k < m, Gamma (b k : ℂ) ≠ 0) :
    (∑ k ∈ Finset.range m, Finsupp.single (b k) (1 : ℤ)).prod (fun x k => Gamma (x : ℂ) ^ k) =
      ∏ k ∈ Finset.range m, Gamma (b k : ℂ) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Finset.prod_range_succ, Finsupp.prod_add_index,
      ih fun k hk => hb k (by omega), Finsupp.prod_single_index (by simp), zpow_one]
    · intro x _; simp
    · intro x hx b₁ b₂
      refine zpow_add₀ ?_ _ _
      rcases Finset.mem_union.mp hx with h | h
      · obtain ⟨k, hk, hx⟩ := Finset.mem_biUnion.mp (Finsupp.support_finset_sum h)
        rw [Finsupp.support_single_subset hx |> Finset.mem_singleton.mp]
        exact hb k (by have := Finset.mem_range.mp hk; omega)
      · rw [Finsupp.support_single_subset h |> Finset.mem_singleton.mp]; exact hb m (by omega)

/-- `r^q` is algebraic for `r ∈ ℕ`, `q ∈ ℚ`. -/
theorem isAlgebraic_natCast_cpow_rat (r : ℕ) (q : ℚ) : IsAlgebraic ℚ ((r : ℂ) ^ (q : ℂ)) := by
  refine IsAlgebraic.of_pow (n := q.den) q.pos ?_
  rw [← cpow_nat_mul, show (q.den : ℂ) * q = (q.num : ℤ) by
    have h := Rat.mul_den_eq_num q
    have h' : ((q : ℂ) * (q.den : ℂ)) = (q.num : ℂ) := by exact_mod_cast h
    rw [mul_comm]; exact h', cpow_intCast]
  have : ((r : ℂ) ^ q.num) = algebraMap ℚ ℂ ((r : ℚ) ^ q.num) := by simp
  rw [this]; exact isAlgebraic_algebraMap _

/-- The multiplication relation evaluates to `2^{(n−1)/2} n^{1/2 − na}`. -/
theorem gammaMonomialValue_multiplicationRel {n : ℕ} (hn : 1 ≤ n) {a : ℚ}
    (ha : Admissible (n * a)) (hk : ∀ k < n, Admissible (a + k / n)) :
    gammaMonomialValue (multiplicationRel n a) =
      (2 : ℂ) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * a) := by
  have hG := gamma_ne_zero_of_admissible ha
  have hGk : ∀ k < n, Gamma (((a + k / n : ℚ)) : ℂ) ≠ 0 := fun k h =>
    gamma_ne_zero_of_admissible (hk k h)
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, multiplicationRel]
  rw [Finsupp.prod_add_index, prod_sum_single _ n hGk, Finsupp.prod_single_index (by simp)]
  · have hgm := GammaMultiplication.gauss_multiplication n hn (a : ℂ)
    push_cast at hgm ⊢
    have hG' : Gamma ((n : ℂ) * a) ≠ 0 := by exact_mod_cast hG
    rw [hgm, show (2 * π : ℂ) = ((2 : ℝ) : ℂ) * (π : ℂ) by push_cast; rfl,
      mul_cpow_ofReal_nonneg (by norm_num) Real.pi_pos.le, neg_div, cpow_neg, zpow_neg_one]
    have hpw : (π : ℂ) ^ (((n : ℂ) - 1) / 2) ≠ 0 := by
      rw [Ne, cpow_eq_zero_iff]; exact fun h => hpi h.1
    push_cast
    field_simp
  · intro x _; simp
  · intro x hx b₁ b₂
    refine zpow_add₀ ?_ _ _
    rcases Finset.mem_union.mp hx with h | h
    · obtain ⟨k, hk', hx⟩ := Finset.mem_biUnion.mp (Finsupp.support_finset_sum h)
      rw [Finsupp.support_single_subset hx |> Finset.mem_singleton.mp]
      exact hGk k (Finset.mem_range.mp hk')
    · rw [Finsupp.support_single_subset h |> Finset.mem_singleton.mp]; exact hG
/-- Every standard generator (translation, reflection, multiplication, integer) evaluates to an
algebraic number: `a`, `1/sin(πa)`, `2^{(n−1)/2} n^{1/2−na}`, `n!`. -/
theorem isAlgebraic_gammaMonomialValue_of_standardGen {v : GammaMonomial} (hv : StandardGen v) :
    IsAlgebraic ℚ (gammaMonomialValue v) := by
  cases hv with
  | translation a ha =>
    rw [gammaMonomialValue_translationRel ha]
    have : ((a : ℂ)) = algebraMap ℚ ℂ a := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  | reflection a ha h1 =>
    rw [gammaMonomialValue_reflectionRel ha h1]; exact (isAlgebraic_sin_pi_rat a).inv
  | multiplication n hn a ha hk =>
    rw [gammaMonomialValue_multiplicationRel hn ha hk]
    have h1 := isAlgebraic_natCast_cpow_rat 2 (((n : ℚ) - 1) / 2)
    have h2 := isAlgebraic_natCast_cpow_rat n (1 / 2 - n * a)
    push_cast at h1 h2
    exact h1.mul h2
  | integer n =>
    rw [gammaMonomialValue_integerRel]
    have : ((n.factorial : ℂ)) = algebraMap ℚ ℂ n.factorial := by simp
    rw [this]; exact isAlgebraic_algebraMap _

end

end QOU.Transcendental.Zeta.GammaStandard
