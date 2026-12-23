import QOU.BraidsAndKnots.JonesPositiveRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.OneLtTwoCos
import Mathlib.Analysis.Complex.Order
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Jones positivity over the complex numbers at `t = e^{2πi/k}`

`√t = e^{iπ/k}` is a primitive `2k`-th root of unity, its loop value is `2 cos(π/k)`, and for
`k ≥ 3` the Markov trace of the Temperley–Lieb algebra over `ℂ` is positive there: `2 cos(π/k)` is
the eigenvalue of the path with `k − 1` vertices, with the positive eigenvector `sin(jπ/k)`, and
positivity passes from `ℝ` to `ℂ` (`QOU.BraidsAndKnots.JonesPositivityBaseChange`).

The results of Jones 1985 that follow are in `JonesBraidIndex.TheoremTen`,
`JonesBraidIndex.TheoremEight` and `QOU.BraidsAndKnots.JonesBraidIndexCorollaries`.

Archimedean step: T3 `positiveRoot_rootS`
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovJonesRoot
open scoped ComplexOrder ComplexConjugate

/-- `√t = e^{iπ/k}`. -/
noncomputable def rootS (k : ℕ) : ℂˣ :=
  Units.mk0 (Complex.exp (((Real.pi / k : ℝ) : ℂ) * Complex.I)) (Complex.exp_ne_zero _)

/-- **Jones positivity over `ℂ`** at `t = e^{2πi/k}`, `k ≥ 3`, where the loop value is `2 cos(π/k)`.
-/
theorem positiveRoot_rootS {k : ℕ} (hk : 3 ≤ k) :
    loop (rootS k) = ((2 * Real.cos (Real.pi / k) : ℝ) : ℂ) ∧ PositiveRoot (rootS k) k := by
  have hl : loop (rootS k) = ((2 * Real.cos (Real.pi / k) : ℝ) : ℂ) := by
    rw [loop, Units.val_inv_eq_inv_val]
    change Complex.exp _ + (Complex.exp _)⁻¹ = _
    rw [← Complex.exp_neg, ← neg_mul, Complex.ofReal_mul, Complex.ofReal_cos, Complex.ofReal_ofNat, Complex.two_cos]
  have h0 := two_cos_pos hk
  refine ⟨hl, ?_, ?_, ⟨(loop (rootS k))⁻¹, mul_inv_cancel₀ ?_⟩, fun h4 => ?_, fun hε T n => ?_⟩
  · rw [Units.val_inv_eq_inv_val]
    change conj (Complex.exp _) = (Complex.exp _)⁻¹
    rw [← Complex.exp_conj, ← Complex.exp_neg, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]
  · have h := Complex.isPrimitiveRoot_exp (2 * k) (by omega)
    have e : (rootS k : ℂ) = Complex.exp (2 * Real.pi * Complex.I / (2 * k : ℕ)) := by
      change Complex.exp _ = _
      congr 1
      push_cast
      rw [mul_assoc, mul_div_mul_left _ _ two_ne_zero, mul_div_right_comm]
    rwa [e]
  · rw [hl, Complex.ofReal_ne_zero]; exact h0.ne'
  · rw [hl, ← Complex.ofReal_pow, ← Complex.ofReal_one, Complex.real_lt_real]
    nlinarith [one_lt_two_cos h4]
  · exact positive_of_graph (φ := Complex.ofRealHom) (i := Complex.I) Complex.conj_ofReal
      (fun a ha => Complex.zero_le_real.2 ha) Complex.I_mul_I Complex.conj_I
      (fun c => ⟨c.re, c.im, (Complex.re_add_im c).symm⟩) (A := adjFin (n := k - 1)) adjFin_symm' (mul_inv_nu nuA_pos)
      (nuA_eig (by omega)) ⟨0, by omega⟩ (mul_inv_cancel₀ h0.ne') (inv_nonneg.2 h0.le) hl.symm hε T _ n

end QOU.LinkCarrier
