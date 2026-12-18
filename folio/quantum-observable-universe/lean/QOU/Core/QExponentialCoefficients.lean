import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-!
# QOU.Core.QExponentialCoefficients — the coefficients of `exp_q` are `1/[n]_q!`

Algebraic half of `prop:q-exponential-taylor`. Over any commutative ring `R`, the
Jackson derivative acts on a formal power series by
`D_q (∑ aₙ xⁿ) = ∑ [m+1]_q a_{m+1} xᵐ` (`jacksonDeriv`), where `[n]_q = ∑_{i<n} qⁱ` is
the polynomial `q`-integer, so no division appears.

`jacksonDeriv_eq_self_iff`: a power series `f` satisfies `D_q f = f` and `f(0) = 1`
**iff** `[n]_q! · aₙ = 1` for every `n`. So the solution, if any, has coefficients the
inverses of the Jackson factorials, it exists exactly when every `[n]_q!` is a unit
(`exists_jacksonDeriv_eq_self_iff`), and it is unique (`jacksonDeriv_eq_self_unique`).
No fractions enter the statements (owner ruling 2026-12-07); the `q`-factorial is the
divided-power denominator.

The convergence of `∑ xⁿ/[n]_q!` for real `q > 1` is the archimedean half,
`QOU.qExponentialTaylor`.

-- Ref: [leitner2026] prop:q-exponential-taylor
-- Ref: [gasper-rahman-2004] Gasper–Rahman, *Basic Hypergeometric Series*, §1.3
-/

namespace QOU.Core.QExponentialCoefficients

open PowerSeries MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

variable {R : Type*} [CommRing R]

/-- The Jackson derivative on formal power series: `D_q (xⁿ) = [n]_q x^{n-1}`. -/
noncomputable def jacksonDeriv (q : R) (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun m => qInt q (m + 1) * coeff (m + 1) f

@[simp] theorem coeff_jacksonDeriv (q : R) (f : PowerSeries R) (m : ℕ) :
    coeff m (jacksonDeriv q f) = qInt q (m + 1) * coeff (m + 1) f := by
  simp [jacksonDeriv]

/-- **The coefficients of the `q`-exponential.** `D_q f = f` with `f(0) = 1` holds exactly
when `[n]_q! · aₙ = 1` for every `n`. -/
theorem jacksonDeriv_eq_self_iff (q : R) (f : PowerSeries R) :
    (jacksonDeriv q f = f ∧ constantCoeff f = 1) ↔
      ∀ n, qFact q n * coeff n f = 1 := by
  constructor
  · rintro ⟨hD, h0⟩ n
    induction n with
    | zero => simpa [qFact] using h0
    | succ m ih =>
      have hm : qInt q (m + 1) * coeff (m + 1) f = coeff m f := by
        rw [← coeff_jacksonDeriv, hD]
      rw [qFact_succ, mul_assoc, hm, ih]
  · intro h
    refine ⟨?_, ?_⟩
    · ext m
      rw [coeff_jacksonDeriv]
      -- `qFact m` is a unit (its inverse is `coeff m f`), so cancel it.
      have hu : IsUnit (qFact q m) := isUnit_of_mul_eq_one _ _ (h m)
      apply hu.mul_left_cancel
      have h1 := h (m + 1)
      rw [qFact_succ] at h1
      rw [h m, ← mul_assoc, h1]
    · simpa [qFact] using h 0

/-- **Uniqueness.** Two power series solving `D_q f = f`, `f(0) = 1` are equal. -/
theorem jacksonDeriv_eq_self_unique (q : R) {f g : PowerSeries R}
    (hf : jacksonDeriv q f = f ∧ constantCoeff f = 1)
    (hg : jacksonDeriv q g = g ∧ constantCoeff g = 1) : f = g := by
  have hf' := (jacksonDeriv_eq_self_iff q f).1 hf
  have hg' := (jacksonDeriv_eq_self_iff q g).1 hg
  ext n
  have hu : IsUnit (qFact q n) := isUnit_of_mul_eq_one _ _ (hf' n)
  exact hu.mul_left_cancel ((hf' n).trans (hg' n).symm)

/-- **Existence.** A solution exists exactly when every Jackson factorial is a unit; it is
then `∑ xⁿ · [n]_q!⁻¹`. -/
theorem exists_jacksonDeriv_eq_self_iff (q : R) :
    (∃ f : PowerSeries R, jacksonDeriv q f = f ∧ constantCoeff f = 1) ↔
      ∀ n, IsUnit (qFact q n) := by
  constructor
  · rintro ⟨f, hf⟩ n
    exact isUnit_of_mul_eq_one _ _ ((jacksonDeriv_eq_self_iff q f).1 hf n)
  · intro hu
    refine ⟨PowerSeries.mk fun n => ((hu n).unit⁻¹ : Rˣ), ?_⟩
    rw [jacksonDeriv_eq_self_iff]
    intro n
    simp

end QOU.Core.QExponentialCoefficients
