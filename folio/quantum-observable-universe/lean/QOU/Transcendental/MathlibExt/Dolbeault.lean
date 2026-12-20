import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Complex.RealDeriv

/-!
# The Wirtinger (Dolbeault) operators `∂` and `∂̄` on `ℂ`

Mathlib has no Dolbeault complex. This file gives its degree-0 part on the complex line: for a
function `f : ℂ → ℂ`, real-differentiable at `z`,

* `dz f z  = (∂f/∂x − i ∂f/∂y)/2`,
* `dzbar f z = (∂f/∂x + i ∂f/∂y)/2`,

so that the real derivative splits as `df_z(v) = ∂f(z)·v + ∂̄f(z)·v̄`
(`fderiv_eq_dz_add_dzbar`). The analytic facts are proved here once, from Mathlib:

* `dzbar_eq_zero_iff`: `∂̄f(z) = 0` iff `f` is complex-differentiable at `z`
  (Cauchy–Riemann);
* `dz_of_differentiableAt`: then `∂f(z) = f'(z)`;
* `dz_comp_holo`, `dzbar_comp_holo`: pullback along a holomorphic map
  (`∂(f∘g) = (∂f∘g)·g'`, `∂̄(f∘g) = (∂̄f∘g)·conj g'`);
* `dz_add`, `dz_sub`, `dz_const_mul` and the `dzbar` versions, `dzbar_mul_holo`: linearity and
  the Leibniz rule against a holomorphic factor;
* `dzbar_dz_eq_dz_dzbar`: `∂̄∂ = ∂∂̄` on `C²` functions (symmetry of the second derivative);
* `dzbar_ofReal`, `dzbar_dz_ofReal_im`: for real-valued `φ`, `∂̄φ = conj ∂φ` and
  `∂̄∂φ` is real (it is `Δφ/4`).

Everything downstream can then be done with these identities and algebra.

Archimedean step: T3 `rlinear_eq`. The remaining 22 statement(s) of this file are one per module in the `Dolbeault/` chain; import `QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm` for all of them.
-/

open Complex

namespace Dolbeault

/-- `∂f(z) = (∂ₓf − i ∂ᵧf)/2`. -/
noncomputable def dz (f : ℂ → ℂ) (z : ℂ) : ℂ := (fderiv ℝ f z 1 - I * fderiv ℝ f z I) / 2

/-- `∂̄f(z) = (∂ₓf + i ∂ᵧf)/2`. -/
noncomputable def dzbar (f : ℂ → ℂ) (z : ℂ) : ℂ := (fderiv ℝ f z 1 + I * fderiv ℝ f z I) / 2

/-- Every real-linear `ℂ → ℂ` is `v ↦ a v + b v̄`. -/
theorem rlinear_eq (L : ℂ →L[ℝ] ℂ) (v : ℂ) :
    L v = (L 1 - I * L I) / 2 * v + (L 1 + I * L I) / 2 * (starRingEnd ℂ) v := by
  have hv : v = (v.re : ℝ) • (1 : ℂ) + (v.im : ℝ) • I := by
    apply Complex.ext <;> simp
  conv_lhs => rw [hv]
  rw [map_add, map_smul, map_smul]
  conv_rhs => rw [hv]
  simp only [Complex.real_smul, map_add, map_mul, Complex.conj_ofReal, map_one, Complex.conj_I]
  ring_nf
  rw [Complex.I_sq]
  ring

end Dolbeault
