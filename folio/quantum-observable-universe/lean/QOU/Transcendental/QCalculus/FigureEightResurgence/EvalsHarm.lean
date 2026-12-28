import QOU.Transcendental.QCalculus.FigureEightResurgence.SeriesDefs
import QCalculus.FigureEightStokesDeterminant
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsAdd
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMonomial
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsGeometric

/-!
# The value of the harmonic q-sum

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: T3 evals_harm
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The value of `∑ⱼ (1 + qʲ)/(1 − qʲ)`.** -/
theorem evals_harm {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (n : ℕ) :
    Evals ρ κ (toC (∑ j ∈ Finset.range n, QCalculus.FigureEightStokesQSeries.ratio ℤ j)) (n * (2 * (1 - ρ)⁻¹))
      (harm κ n) := by
  induction n with
  | zero => simpa [harm] using evals_monomial ρ κ 0 0
  | succ n ih =>
    have g := congrArg toC (QCalculus.FigureEightStokesQSeries.one_sub_mul_inv ℤ n)
    rw [map_mul, map_one, map_sub, map_one, map_pow, toC, PowerSeries.map_X] at g
    obtain ⟨⟨S, hS, r1⟩, r2⟩ := evals_add hρ ih (evals_mul hρ hκ
      (evals_add hρ (evals_monomial ρ κ 1 0) (evals_monomial ρ κ 1 (n + 1))) (evals_geometric hρ h1 hκ n g))
    have e : toC (∑ j ∈ Finset.range (n + 1), QCalculus.FigureEightStokesQSeries.ratio ℤ j) =
        toC (∑ j ∈ Finset.range n, QCalculus.FigureEightStokesQSeries.ratio ℤ j) +
          (PowerSeries.C 1 * PowerSeries.X ^ 0 + PowerSeries.C 1 * PowerSeries.X ^ (n + 1)) *
            PowerSeries.map (Int.castRingHom ℂ) (PowerSeries.invOfUnit (1 - PowerSeries.X ^ (n + 1)) (1 : ℤˣ)) := by
      rw [Finset.sum_range_succ, map_add, QCalculus.FigureEightStokesQSeries.ratio, map_mul]
      simp only [toC, map_add, map_one, map_pow, PowerSeries.map_X, one_mul, pow_zero]
    rw [e]
    refine ⟨⟨S, hS.trans ?_, r1⟩, ?_⟩
    · have p : ρ ^ (n + 1) ≤ 1 := pow_le_one₀ hρ h1.le
      have i : 0 ≤ (1 - ρ)⁻¹ := inv_nonneg.2 (by linarith)
      have := mul_le_mul_of_nonneg_right p i
      simp only [norm_one, one_mul, pow_zero]
      push_cast
      linarith
    · convert r2 using 1
      rw [harm, harm, Finset.sum_Icc_succ_top (by omega)]
      simp only [one_mul, pow_zero, div_eq_mul_inv]


end QOU.QCalculus.FigureEightResurgence
