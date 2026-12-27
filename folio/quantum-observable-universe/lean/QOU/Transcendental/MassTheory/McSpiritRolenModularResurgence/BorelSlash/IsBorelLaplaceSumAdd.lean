import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSlash.CoeffBorelOnePrime

/-!
# McSpirit–Rolen, Theorem 1.5: operations on Borel–Laplace sums: `IsBorelLaplaceSum.add`

A step of `BorelSlash`.

Archimedean step: T2 IsBorelLaplaceSum.add
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- Borel–Laplace sums add. -/
theorem IsBorelLaplaceSum.add {φ ψ : PowerSeries ℂ} {θ : ℝ} {z s s' : ℂ}
    (h : IsBorelLaplaceSum φ θ z s) (h' : IsBorelLaplaceSum ψ θ z s') :
    IsBorelLaplaceSum (φ + ψ) θ z (s + s') := by
  obtain ⟨h0, B, hg, ha, hi, rfl⟩ := h
  obtain ⟨-, B', hg', ha', hi', rfl⟩ := h'
  have e : laplaceIntegrand (B + B') θ z = laplaceIntegrand B θ z + laplaceIntegrand B' θ z := by
    funext t; simp only [laplaceIntegrand, Pi.add_apply]; ring
  refine ⟨h0, B + B', ⟨hg.1.add hg'.1, ?_⟩, fun t ht => (ha t ht).add (ha' t ht), ?_, ?_⟩
  · filter_upwards [hg.2, hg'.2] with u h1 h2
    refine (h1.add h2).congr_fun fun n => ?_
    simp only [coeff_borel_one', map_add]; ring
  · rw [e]; exact hi.add hi'
  · rw [e]; simp only [Pi.add_apply]; rw [integral_add hi hi', mul_add]

end QOU.MassTheory.McSpiritRolenModularResurgence
