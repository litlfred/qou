import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoInvSymQInt
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Complex.Basic

/-!
# The `q`-dilogarithm on the closed unit disc as `q → 1`

Dominated convergence with the bound `1/[n]_q ≤ 1/n`.

Archimedean step: T2 tendsto_Li2qC
-/

namespace QOU.Transcendental.MassTheory.FigureEightTraceEvaluation

open Filter Topology SymQIntReciprocalBound

/-- The symmetric `q`-dilogarithm `Li₂^q(z) = Σ_{n ≥ 1} zⁿ / (n [n]_q)` at a complex argument
(index shifted by one). -/
noncomputable def Li2qC (q : ℝ) (z : ℂ) : ℂ :=
  ∑' n : ℕ, z ^ (n + 1) * (((((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹ : ℝ)) : ℂ)

/-- On the closed unit disc `Li₂^q(z) → Li₂(z)` as `q → 1`. -/
theorem tendsto_Li2qC {z : ℂ} (hz : ‖z‖ ≤ 1) :
    Tendsto (fun q : ℝ => Li2qC q z) (𝓝 1)
      (𝓝 (∑' n : ℕ, z ^ (n + 1) * ((((n : ℝ) + 1)⁻¹ * ((n : ℝ) + 1)⁻¹ : ℝ) : ℂ))) := by
  have hsum : Summable (fun n : ℕ => ((n : ℝ) + 1)⁻¹ * ((n : ℝ) + 1)⁻¹) := by
    have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    refine this.congr fun n => ?_
    push_cast; rw [one_div, sq, mul_inv]
  refine tendsto_tsum_of_dominated_convergence hsum (fun n => ?_) ?_
  · have h := tendsto_inv_symQInt (n + 1) (by omega)
    push_cast at h
    exact ((Complex.continuous_ofReal.tendsto _).comp (h.const_mul _)).const_mul _
  · filter_upwards [lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)] with q hq n
    obtain ⟨h0, h1, -⟩ := inv_symQInt_bound hq (n := n + 1) (by omega)
    push_cast at h1
    have hn : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := by positivity
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    calc ‖z‖ ^ (n + 1) * (((n : ℝ) + 1)⁻¹ * (symQInt q (n + 1))⁻¹)
        ≤ 1 * (((n : ℝ) + 1)⁻¹ * ((n : ℝ) + 1)⁻¹) := by
          gcongr
          exact pow_le_one₀ (norm_nonneg z) hz
      _ = _ := one_mul _

end QOU.Transcendental.MassTheory.FigureEightTraceEvaluation
