import QOU.Transcendental.MassTheory.SymQIntReciprocalBound
import Mathlib.Topology.Algebra.Order.Field

/-!
# The reciprocal symmetric `q`-integer tends to `1/n`

Archimedean step: T2 tendsto_inv_symQInt
-/

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open Filter Topology SymQIntReciprocalBound

/-- `1/[n]_q → 1/n` as `q → 1`. -/
theorem tendsto_inv_symQInt (n : ℕ) (hn : 1 ≤ n) :
    Tendsto (fun q : ℝ => (symQInt q n)⁻¹) (𝓝 1) (𝓝 (n : ℝ)⁻¹) := by
  have hc : ContinuousAt (fun q : ℝ => symQInt q n) 1 := by
    unfold symQInt
    refine ContinuousAt.div (by fun_prop) (by fun_prop) (by simp)
  have h1 : symQInt 1 n = n := by simp [symQInt]
  have := hc.tendsto.inv₀ (by rw [h1]; exact_mod_cast (by omega : n ≠ 0))
  rwa [h1] at this

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation
