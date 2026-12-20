import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# `LatticeLocalCLT`, step 1 of 11: the return kernel on `ℤ` and its rescaling

The overview is in `LatticeLocalCLT.lean`.

`latticeReturn t = (2π)⁻¹ ∫_{−π}^{π} exp(−2t(1 − cos k)) dk` is the diagonal value
`e^{tΔ}(0, 0)` of the heat semigroup of the nearest-neighbour Laplacian
`(Δf)(n) = f(n+1) + f(n−1) − 2f(n)` on `ℤ`: the characters `n ↦ e^{ikn}` diagonalise `Δ`
with eigenvalue `−2(1 − cos k)`, and Fourier inversion on `ℤ` gives the integral. By the
integral representation `I₀(z) = π⁻¹ ∫₀^π e^{z cos θ} dθ` it equals `e^{−2t} I₀(2t)`.
Step 9 (`FlatKernelIdentification`) proves the second identification: `latticeReturn t` is
the corpus's flat walk kernel `flatKernel t 0 = e^{−2t} I₀(2t)` (`QWalkHeatKernel`).

`sqrt_mul_latticeReturn`: the substitution `k = u/√t` turns `√t · latticeReturn t` into
`(2π)⁻¹ ∫_ℝ` of the integrand on the window `(−π√t, π√t]`, extended by zero.

-- Ref: [lawler-limic2010] G. F. Lawler, V. Limic, Random Walk: A Modern Introduction, CUP (2010), §2.1 and §2.5.
-- Ref: [dlmf-ch10] NIST DLMF 10.32.1 (integral representation of I₀).

Archimedean step: T3 sqrt_mul_latticeReturn
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real MeasureTheory Set

/-- The return kernel of the continuous-time nearest-neighbour walk on `ℤ`, as its Fourier
integral: `(2π)⁻¹ ∫_{−π}^{π} exp(−2t(1 − cos k)) dk`. -/
noncomputable def latticeReturn (t : ℝ) : ℝ :=
  (2 * π)⁻¹ * ∫ k in (-π)..π, exp (-(2 * t * (1 - cos k)))

/-- The rescaled integrand `u ↦ exp(−2t(1 − cos(u/√t)))` on `(−π√t, π√t]`, zero outside. -/
noncomputable def scaled (t u : ℝ) : ℝ :=
  Set.indicator (Ioc (-π * √t) (π * √t)) (fun u => exp (-(2 * t * (1 - cos (u / √t))))) u

/-- **Rescaling.** `√t · latticeReturn t = (2π)⁻¹ ∫_ℝ scaled t` for `t > 0`. -/
theorem sqrt_mul_latticeReturn (t : ℝ) (ht : 0 < t) :
    √t * latticeReturn t = (2 * π)⁻¹ * ∫ u, scaled t u := by
  have hs : 0 < √t := sqrt_pos.mpr ht
  unfold latticeReturn scaled
  rw [integral_indicator measurableSet_Ioc, ← intervalIntegral.integral_of_le
    (by nlinarith [pi_pos]), intervalIntegral.integral_comp_div
    (fun k => exp (-(2 * t * (1 - cos k)))) hs.ne']
  simp only [neg_mul, neg_div, mul_div_cancel_right₀ _ hs.ne', smul_eq_mul]
  ring

end LatticeLocalCLT
end QOU.Archimedean
