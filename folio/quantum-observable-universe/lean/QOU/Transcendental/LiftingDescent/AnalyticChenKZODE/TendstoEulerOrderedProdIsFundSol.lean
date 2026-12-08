import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.EulerOrderedProdErrorBound

/-!
# `AnalyticChenKZODE`, step 8 of 12: `tendsto_eulerOrderedProd_isFundSol`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T2 tendsto_eulerOrderedProd_isFundSol
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- **Convergence of `N`-Step Ordered Products to the Continuous Multiplicative Integral:**
    `eulerOrderedProd X N → U 1` as `N → ∞` for any continuous connection `X : ℝ → A` on `[0, 1]`. -/
theorem tendsto_eulerOrderedProd_isFundSol {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) :
    Tendsto (eulerOrderedProd X) atTop (nhds (U 1)) := by
  obtain ⟨M₀, hM₀⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn hXc
  set M := max M₀ 0
  have hM0 : 0 ≤ M := le_max_right M₀ 0
  have hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M := fun t ht => (hM₀ t ht).trans (le_max_left M₀ 0)
  rw [Metric.tendsto_atTop]
  intro ε hε
  set C := M ^ 2 * Real.exp (2 * M)
  obtain ⟨N₀, hN₀⟩ := exists_nat_gt (C / ε)
  refine ⟨max N₀ 1, fun N hN => ?_⟩
  have hN1 : 1 ≤ N := (le_max_right N₀ 1).trans hN
  have hNN₀ : (N₀ : ℝ) ≤ (N : ℝ) := Nat.cast_le.mpr ((le_max_left N₀ 1).trans hN)
  have hNpos : (0 : ℝ) < (N : ℝ) := Nat.cast_pos.mpr (Nat.lt_of_lt_of_le Nat.zero_lt_one hN1)
  rw [dist_comm, dist_eq_norm]
  calc ‖U 1 - eulerOrderedProd X N‖
      ≤ C / (N : ℝ) := eulerOrderedProd_error_bound hXc hU hM0 hX hN1
    _ < ε := by
        rw [div_lt_iff₀ hNpos]
        have hlt : C < (N₀ : ℝ) * ε := (div_lt_iff₀ hε).mp hN₀
        nlinarith

end PicardAndGronwall

end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
