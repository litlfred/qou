import QOU.Transcendental.Zeta.GammaStandardRelations.GammaMonomialValueMultiplicationRel

/-!
# Evaluating Γ-monomials; the standard relations are sound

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

The earlier steps of this file are a chain of modules under `GammaStandardRelations/`, one
archimedean step each (issue #12834).

Archimedean step: T1 isAlgebraic_gammaMonomialValue_of_standardGen
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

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
