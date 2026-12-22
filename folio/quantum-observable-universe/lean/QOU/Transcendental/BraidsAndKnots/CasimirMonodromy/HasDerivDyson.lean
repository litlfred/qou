import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Iterated integrals

`dyson Y`: `u_0 = 1` and `u_{k+1}(t) = ∫₀ᵗ Y(s) u_k(s) ds`. For continuous `Y`,
`u_{k+1}' = Y u_k`. The generating series is `dysonSeries Y t = Σ_k u_k(t) h^k`.

Archimedean step: T3 `hasDerivWithinAt_dyson` (the fundamental theorem of calculus).
-/

set_option autoImplicit false

open Set MeasureTheory

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- The iterated integrals of `Y`: `u_0 = 1`, `u_{k+1}(t) = ∫₀ᵗ Y(s) u_k(s) ds`. -/
noncomputable def dyson (Y : ℝ → A) : ℕ → ℝ → A
  | 0 => fun _ => 1
  | k + 1 => fun t => ∫ s in (0 : ℝ)..t, Y s * dyson Y k s

/-- The generating series `Σ_k u_k(t) h^k`. -/
noncomputable def dysonSeries (Y : ℝ → A) (t : ℝ) : PowerSeries A :=
  PowerSeries.mk fun k => dyson Y k t

theorem hasDerivWithinAt_dyson {Y : ℝ → A} (hY : ContinuousOn Y (Icc 0 1)) (k : ℕ) :
    ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (dyson Y (k + 1)) (Y t * dyson Y k t) (Icc 0 1) t := by
  have main : ∀ j, ContinuousOn (dyson Y j) (Icc 0 1) →
      ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (dyson Y (j + 1)) (Y t * dyson Y j t) (Icc 0 1) t := by
    intro j hj t ht
    have hc : ContinuousOn (fun s => Y s * dyson Y j s) (Icc 0 1) := hY.mul hj
    haveI : Fact (t ∈ Icc (0 : ℝ) 1) := ⟨ht⟩
    exact intervalIntegral.integral_hasDerivWithinAt_right
      ((hc.mono (by rw [uIcc_of_le ht.1]; exact Icc_subset_Icc_right ht.2)).intervalIntegrable)
      (hc.stronglyMeasurableAtFilter_nhdsWithin measurableSet_Icc t) (hc t ht)
  have hcont : ∀ j, ContinuousOn (dyson Y j) (Icc 0 1) := fun j => by
    induction j with
    | zero => exact continuousOn_const
    | succ j ih => exact fun t ht => (main j ih t ht).continuousWithinAt
  exact main k (hcont k)

end KZHolonomy
