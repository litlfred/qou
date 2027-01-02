import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.TendstoInvSymQInt
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# `DepthNPolylogLimit`, `tendsto_qPolylog`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `DepthNPolylogLimit.lean`.

Archimedean step: T2 tendsto_qPolylog
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.DepthNPolylogLimit
open Polylog Complex Filter Topology Asymptotics SymQIntReciprocalBound FigureEightTraceEvaluation

/-- The `q`-polylogarithm `Σ zᵏ / (kᵃ [k]_qᵇ)` of weight `a + b`, with the symmetric `q`-integers. -/
noncomputable def qPolylog (a b : ℕ) (q : ℝ) (z : ℂ) : ℂ :=
  ∑' k : ℕ, z ^ (k + 1) * (((((k : ℝ) + 1)⁻¹ ^ a * (symQInt q (k + 1))⁻¹ ^ b : ℝ)) : ℂ)

/-- On the open disc, and on the closed disc in weight at least two, the `q`-polylogarithm tends to the polylogarithm as `q → 1`. -/
theorem tendsto_qPolylog {a b : ℕ} {z : ℂ} (h : ‖z‖ < 1 ∨ ‖z‖ ≤ 1 ∧ 2 ≤ a + b) :
    Tendsto (fun q : ℝ => qPolylog a b q z) (𝓝 1) (𝓝 (polylog (a + b) z)) := by
  have hsum : Summable (fun k : ℕ => ‖z‖ ^ (k + 1) * ((k : ℝ) + 1)⁻¹ ^ (a + b)) := by
    have : Summable (term (a + b) z) := h.elim (fun h => summable_term_of_norm_lt h _) fun h => summable_term_of_norm_le h.1 h.2
    refine this.norm.congr fun k => ?_
    rw [norm_term, realTerm, div_eq_mul_inv, inv_pow]; push_cast; rfl
  have hp : polylog (a + b) z = ∑' k : ℕ, z ^ (k + 1) * ((((k : ℝ) + 1)⁻¹ ^ a * ((k : ℝ) + 1)⁻¹ ^ b : ℝ) : ℂ) := by
    rw [polylog]
    refine tsum_congr fun k => ?_
    push_cast
    rw [div_eq_mul_inv, ← pow_add, inv_pow]
  rw [hp]
  refine tendsto_tsum_of_dominated_convergence hsum (fun k => ?_) ?_
  · have h := tendsto_inv_symQInt (k + 1) (by omega)
    push_cast at h
    exact ((Complex.continuous_ofReal.tendsto _).comp ((h.pow b).const_mul _)).const_mul _
  · filter_upwards [lt_mem_nhds (show (0 : ℝ) < 1 by norm_num)] with q hq k
    obtain ⟨h0, h1, -⟩ := inv_symQInt_bound hq (n := k + 1) (by omega)
    push_cast at h1
    have hn : (0 : ℝ) < ((k : ℝ) + 1)⁻¹ := by positivity
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (by positivity), pow_add _ a b]
    gcongr ?_ * (?_ * ?_)
    exact pow_le_pow_left₀ h0.le h1 b

end QOU.Transcendental.MassTheory.DepthNPolylogLimit
