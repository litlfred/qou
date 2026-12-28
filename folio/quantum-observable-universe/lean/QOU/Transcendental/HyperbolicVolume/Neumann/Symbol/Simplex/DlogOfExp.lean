import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.SymbolSub

/-!
# The derivative of a logarithm of a linear form

Let `l` be a differentiable function with `exp (2 l) = f²`, where `f` is a linear form on the second column of `β`. Then `dl = df / f`.

Archimedean step: T3 dlogForm_eq_fderiv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **`dlog f = dl`** for a logarithm `l` of `± f`. -/
theorem dlogForm_eq_fderiv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) {x : Fin 2 → ℂ}
    (hx : columnForm x β p ≠ 0) {l : (Fin 3 → ℝ) → ℂ} (hl : DifferentiableAt ℝ l p)
    (h : ∀ᶠ q in 𝓝 p, Complex.exp (2 * l q) = columnForm x β q ^ 2) (k : Fin 3) : dlogForm x β p k = fderiv ℝ l p (Pi.single k 1) := by
  have hf : DifferentiableAt ℝ (columnForm x β) p := ((hβ 0 1).const_mul (x 0)).add ((hβ 1 1).const_mul (x 1))
  have h1 : HasFDerivAt (fun q => Complex.exp (2 * l q)) (Complex.exp (2 * l p) • ((2 : ℂ) • fderiv ℝ l p)) p :=
    (hl.hasFDerivAt.const_mul (2 : ℂ)).cexp
  have h2 : HasFDerivAt (fun q => columnForm x β q ^ 2) _ p := hf.hasFDerivAt.pow 2
  have h3 := (h1.congr_of_eventuallyEq (h.mono fun q hq => hq.symm)).unique h2
  have h4 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) h3
  simp only [ContinuousLinearMap.smul_apply, smul_eq_mul, h.self_of_nhds, (partial_columnForm hβ x k).1, Nat.add_one_sub_one, pow_one, nsmul_eq_mul,
    Nat.cast_ofNat] at h4
  rw [dlogForm, div_eq_iff hx]
  refine mul_left_cancel₀ (mul_ne_zero two_ne_zero hx) ?_
  linear_combination -h4

end QOU.HyperbolicVolume.Neumann
