import QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal.SpectralNoSurfaceTerm
import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `TransferMatrixNoSurfaceTermReal`, step 5 of 5: `cumulantSum_no_surface_term`

Split from `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cumulantSum_no_surface_term
-/


namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset


/-- **Over `ℝ`, a truncated cumulant sum has no `n^{2/3}` term.** -/
theorem cumulantSum_no_surface_term {δ ε : ℝ}
    (T : QOU.MathlibExt.TemperleyLiebMarkov.MarkovTower δ ε) (R : ℕ) (w : ℕ → ℝ)
    (a b c : ℝ) (η : ℕ → ℝ) (hη : Tendsto η atTop (𝓝 0))
    (h : ∀ n : ℕ, R / 2 ≤ n + 1 →
      ∑ r ∈ range (R + 1), w r *
          QOU.Observations.QCltMarkovCumulantsAllOrders.kap
            (QOU.Observations.QCltMarkovCumulantsGeneral.mom T n) r
        = a * n - b * (n : ℝ) ^ ((2 : ℝ) / 3) + c + η n) :
    b = 0 := by
  obtain ⟨f, g, hfg⟩ := cumulantSum_affine T R w
  refine (no_surface_term f g a b c (fun _ => 0) η tendsto_const_nhds hη ?_).2
  filter_upwards [eventually_ge_atTop (R / 2)] with n hn
  rw [add_zero, ← h n (by omega), hfg n (by omega)]
  ring


end QOU.Nuclear.TransferMatrixNoSurfaceTerm
