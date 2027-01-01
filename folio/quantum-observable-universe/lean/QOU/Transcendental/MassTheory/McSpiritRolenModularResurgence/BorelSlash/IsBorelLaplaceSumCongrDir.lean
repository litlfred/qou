import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSlash.IsBorelLaplaceSumConstMul

/-!
# McSpirit–Rolen, Theorem 1.5: operations on Borel–Laplace sums: `IsBorelLaplaceSum.congr_dir`

A step of `BorelSlash`.

Archimedean step: T2 IsBorelLaplaceSum.congr_dir
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The notion depends on `θ` only modulo `2π`. -/
theorem IsBorelLaplaceSum.congr_dir {φ : PowerSeries ℂ} {θ θ' : ℝ} {z s : ℂ}
    (h : IsBorelLaplaceSum φ θ z s) (e : exp (θ * I) = exp (θ' * I)) :
    IsBorelLaplaceSum φ θ' z s := by
  obtain ⟨h0, B, hg, ha, hi, rfl⟩ := h
  have e1 : laplaceIntegrand B θ z = laplaceIntegrand B θ' z := by
    funext t; simp only [laplaceIntegrand, e]
  rw [exp_neg, e, ← exp_neg] at h0
  exact ⟨h0, B, hg, fun t ht => e ▸ ha t ht, e1 ▸ hi, by rw [e1]⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
