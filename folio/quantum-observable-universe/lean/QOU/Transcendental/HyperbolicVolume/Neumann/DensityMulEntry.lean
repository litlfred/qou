import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient
import QOU.Transcendental.HyperbolicVolume.Neumann.MaurerCartan

/-!
# The density in terms of the derivatives of three entries

Archimedean step: T3 density_mul_entry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The density in terms of the derivatives of `a`, `b` and `d`. -/
theorem density_mul_entry {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h1 : ∀ a b, DifferentiableAt ℝ (fun q => u q a b) p) :
    density u p * u p 0 1 = partialDeriv u p 0 1 1 * (partialDeriv u p 1 0 0 * partialDeriv u p 2 0 1 - partialDeriv u p 2 0 0 * partialDeriv u p 1 0 1) +
      partialDeriv u p 1 1 1 * (partialDeriv u p 2 0 0 * partialDeriv u p 0 0 1 - partialDeriv u p 0 0 0 * partialDeriv u p 2 0 1) +
        partialDeriv u p 2 1 1 * (partialDeriv u p 0 0 0 * partialDeriv u p 1 0 1 - partialDeriv u p 1 0 0 * partialDeriv u p 0 0 1) := by
  rw [density_eq_tri, logDeriv_eq_left, logDeriv_eq_left, logDeriv_eq_left]
  exact tri_left (fun k => partialDeriv u p k 0 0) (fun k => partialDeriv u p k 0 1) (fun k => partialDeriv u p k 1 0)
    (fun k => partialDeriv u p k 1 1) (sl_det (u p)) (trace_logDeriv h1)

end QOU.HyperbolicVolume.Neumann
