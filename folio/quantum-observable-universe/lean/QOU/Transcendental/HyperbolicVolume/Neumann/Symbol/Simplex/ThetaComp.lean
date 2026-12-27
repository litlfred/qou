import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ConeTerm

/-!
# The 1-form ½ (f dg - g df) on a path in the plane

Archimedean step: T3 theta_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set

/-- The 1-form `½ (f dg - g df)` on a path. -/
theorem theta_comp {f g : (Fin 2 → ℝ) → ℂ} {φ : ℝ → Fin 2 → ℝ} {v : Fin 2 → ℝ} {t : ℝ} (hφ : HasDerivAt φ v t) (hf : DifferentiableAt ℝ f (φ t))
    (hg : DifferentiableAt ℝ g (φ t)) :
    theta (fun t => f (φ t)) (fun t => g (φ t)) t = (f (φ t) * fderiv ℝ g (φ t) v - g (φ t) * fderiv ℝ f (φ t) v) / 2 := by
  have h1 : deriv (fun t => f (φ t)) t = fderiv ℝ f (φ t) v := (hf.hasFDerivAt.comp_hasDerivAt t hφ).deriv
  have h2 : deriv (fun t => g (φ t)) t = fderiv ℝ g (φ t) v := (hg.hasFDerivAt.comp_hasDerivAt t hφ).deriv
  rw [theta, h1, h2]

end QOU.HyperbolicVolume.Neumann
