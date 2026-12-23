import QOU.Transcendental.MathlibExt.LatticeGreen.Basic

/-!
# The structure functions are the values of the step polynomials

Archimedean step: Euler's formula for the four sums of steps.
-/

namespace LatticeGreen

open Real LatticeWalk

/-- **The value of the sum of the steps on the torus is the number of steps times the structure
function.** -/
theorem torusEval_steps (k : Fin 3 → ℝ) :
    torusEval k fccSteps = 12 * (MathlibExt.CitedLattice.fccLambda k : ℂ) ∧ torusEval k scSteps = 6 * (scLambda k : ℂ)
      ∧ torusEval k bccSteps = 8 * (bccLambda k : ℂ) ∧ torusEval k (bonds 1 * bonds (-1)) = 16 * (diamondLambda k : ℂ) := by
  have h (a b c : ℤ) : torusEval k (mon a b c) = Complex.exp (k 0 * Complex.I) ^ a * Complex.exp (k 1 * Complex.I) ^ b
      * Complex.exp (k 2 * Complex.I) ^ c := by
    have e : torusEval k (mon a b c) = (1 : ℤ) • character k (Multiplicative.ofAdd ![a, b, c]) :=
      AddMonoidAlgebra.lift_single _ _ _
    rw [e, one_smul, ← Complex.exp_int_mul, ← Complex.exp_int_mul, ← Complex.exp_int_mul, ← Complex.exp_add,
      ← Complex.exp_add]
    change Complex.exp _ = _
    congr 1
    rw [Fin.sum_univ_three]
    change (a : ℂ) * k 0 * Complex.I + (b : ℂ) * k 1 * Complex.I + (c : ℂ) * k 2 * Complex.I = _
    ring
  have hc (t : ℝ) : (cos t : ℂ) = (Complex.exp (t * Complex.I) + (Complex.exp (t * Complex.I))⁻¹) / 2 := by
    rw [Complex.ofReal_cos, Complex.cos, ← Complex.exp_neg, neg_mul]
  have n (t : ℝ) : Complex.exp (t * Complex.I) * (Complex.exp (t * Complex.I))⁻¹ = 1 := mul_inv_cancel₀ (Complex.exp_ne_zero _)
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [fccSteps, MathlibExt.CitedLattice.fccLambda]
    simp only [map_add, h, Complex.ofReal_div, Complex.ofReal_add, Complex.ofReal_mul, hc, zpow_one, zpow_neg, zpow_zero]
    push_cast; ring
  · rw [scSteps, axes, axes, scLambda]
    simp only [map_add, h, Complex.ofReal_div, Complex.ofReal_add, hc, zpow_one, zpow_neg, zpow_zero]
    push_cast; ring
  · rw [bccSteps, bccLambda]
    simp only [map_add, map_mul, h, Complex.ofReal_mul, hc, zpow_one, zpow_neg, zpow_zero]
    ring
  · rw [bonds_mul, fccSteps, diamondLambda]
    simp only [map_add, map_ofNat, h, Complex.ofReal_div, Complex.ofReal_add, Complex.ofReal_mul, hc, zpow_one, zpow_neg,
      zpow_zero]
    push_cast; ring

end LatticeGreen
