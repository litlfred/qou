import Mathlib.Analysis.Complex.Conformal
import QOU.Transcendental.MathlibExt.Dbar.CauchyKernel

/-!
# The Cauchy–Riemann operator under a holomorphic change of variable

`dbar (f ∘ τ) = conj τ' · (dbar f) ∘ τ` for `τ` holomorphic: the operator takes values in forms of type
`(0, 1)`.

Archimedean step: T3 dbar_comp

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Complex ComplexConjugate

namespace MathlibExt.Dbar

/-- **`dbar (f ∘ τ) = conj τ' · (dbar f) ∘ τ`** for `τ` holomorphic at `z`. -/
theorem dbar_comp {f τ : ℂ → ℂ} {z : ℂ} (hτ : DifferentiableAt ℂ τ z)
    (hf : DifferentiableAt ℝ f (τ z)) :
    dbar (fun w => f (τ w)) z = conj (deriv τ z) * dbar f (τ z) := by
  have h1 := (hf.hasFDerivAt.comp z (hτ.hasDerivAt.hasFDerivAt.restrictScalars ℝ)).fderiv
  change fderiv ℝ (fun w => f (τ w)) z = _ at h1
  set L := fderiv ℝ f (τ z) with hLdef
  set d := deriv τ z
  have hL : ∀ c : ℂ, L c = c.re * L 1 + c.im * L I := fun c => by
    have h1 := L.map_smul c.re 1
    have h2 := L.map_smul c.im I
    simp only [Complex.real_smul, mul_one] at h1 h2
    conv_lhs => rw [← Complex.re_add_im c]
    rw [map_add, h1, h2]
  have h2 : fderiv ℝ (fun w => f (τ w)) z 1 = L d := by rw [h1]; simp
  have h3 : fderiv ℝ (fun w => f (τ w)) z I = L (I * d) := by rw [h1]; simp
  have h4 : conj d = d.re - d.im * I := by apply Complex.ext <;> simp
  rw [dbar, dbar, h2, h3, hL d, hL (I * d), ← hLdef, h4]
  simp only [Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im]
  push_cast
  linear_combination (d.im : ℂ) * L I * I_sq

end MathlibExt.Dbar
