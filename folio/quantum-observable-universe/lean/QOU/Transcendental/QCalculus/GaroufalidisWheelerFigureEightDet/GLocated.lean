import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG

/-!
# `GaroufalidisWheelerFigureEightDet`, step 4 of 15: `g_located`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 g_located
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- Both series are located: their partial sums, read through any continuous real functional `φ`,
converge to `φ` of the sum as a cut. -/
theorem g_located (φ : ℂ →L[ℝ] ℝ) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (x : ℂ) :
    ConvergesTo (fun n => φ (∑ k ∈ range n, gCoef q k * x ^ k)) (φ (gA q x)) ∧
      ConvergesTo (fun n => φ (∑ k ∈ range n, harm q k * gCoef q k * x ^ k)) (φ (gB q x)) := by
  have key : ∀ {f : ℕ → ℂ}, Summable f →
      ConvergesTo (fun n => φ (∑ k ∈ range n, f k)) (φ (∑' k, f k)) := by
    intro f hf
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1
      ((φ.continuous.tendsto _).comp hf.hasSum.tendsto_sum_nat) ε hε
    exact ⟨N, fun n hn => hN n hn⟩
  have s := summable_g hq0 hq x
  exact ⟨key s.1, key s.2⟩

end QOU.QCalculus.GaroufalidisWheelerFigureEight
