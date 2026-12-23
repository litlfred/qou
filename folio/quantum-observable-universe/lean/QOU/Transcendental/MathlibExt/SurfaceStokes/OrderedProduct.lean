import QOU.Transcendental.MathlibExt.SurfaceStokes.OppositeTransport
import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.TendstoEulerOrderedProdIsFundSol

/-!
# Parallel transport is the limit of ordered products

So `U 1` is the multiplicative integral of `X`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 IsTransport.tendsto_orderedProd
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MeasureTheory

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open MulOpposite KZHolonomy QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

variable [CompleteSpace A]

/-- The ordered product `(1 + ∫_{0}^{1/n} X) (1 + ∫_{1/n}^{2/n} X) ⋯ (1 + ∫_{(n-1)/n}^{1} X)`. -/
noncomputable def orderedProd (X : ℝ → A) (n : ℕ) : A :=
  ((List.range n).map fun j : ℕ => 1 + ∫ t in (j / n : ℝ)..((j + 1 : ℕ) / n : ℝ), X t).prod

theorem IsTransport.tendsto_orderedProd [NormOneClass A] {X U : ℝ → A} (hX : ContinuousOn X I)
    (h : IsTransport X U) : Tendsto (orderedProd X) atTop (𝓝 (U 1)) := by
  have hop : NormOneClass Aᵐᵒᵖ := inferInstance
  have h' : IsLinearFundSol (fun t => op (X t)) (fun t => op (U t)) := isTransport_iff.1 h
  have := tendsto_eulerOrderedProd_isFundSol (continuous_op.comp_continuousOn hX) h'
  have h2 := (continuous_unop.tendsto _).comp this
  refine h2.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have key : ∀ k ≤ n, unop (eulerOrderedStep (fun t => op (X t)) n k)
      = ((List.range k).map fun j : ℕ =>
          1 + ∫ t in (j / n : ℝ)..((j + 1 : ℕ) / n : ℝ), X t).prod := fun k hk => by
    induction k with
    | zero => simp [eulerOrderedStep]
    | succ k ih =>
      have hn' : (0 : ℝ) < n := Nat.cast_pos.2 hn
      have hle : (k / n : ℝ) ≤ (k + 1 : ℕ) / n := by gcongr; exact k.le_succ
      have hi : IntervalIntegrable X volume (k / n) ((k + 1 : ℕ) / n) := by
        refine (hX.mono ?_).intervalIntegrable
        rw [uIcc_of_le hle]
        exact Icc_subset_Icc (by positivity) ((div_le_one hn').2 (Nat.cast_le.2 hk))
      have := (opContinuousLinearEquiv ℝ : A ≃L[ℝ] Aᵐᵒᵖ).toContinuousLinearMap
        |>.intervalIntegral_comp_comm hi
      rw [List.range_succ, List.map_append, List.prod_append, ← ih (Nat.le_of_succ_le hk)]
      simp only [eulerOrderedStep, meshPt, unop_mul, unop_add, unop_one, List.map_cons,
        List.map_nil, List.prod_cons, List.prod_nil, mul_one]
      congr 2
      exact congrArg unop this
  exact key n le_rfl

end SurfaceStokes
