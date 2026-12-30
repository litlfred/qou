import QOU.Transcendental.QCalculus.FigureEightResurgence.SeriesDefs
import QCalculus.FigureEightStokesDeterminant
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMonomial
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsGeometric

/-!
# The value of the inverse q-factorial

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: T3 evals_inv_poch
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The value of `1/(q;q)ₙ²`.** -/
theorem evals_inv_poch {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (n : ℕ) :
    Evals ρ κ (toC (QCalculus.FigureEightStokesQSeries.invQPoch ℤ n)) ((1 - ρ)⁻¹ ^ n) (qPochFin κ κ n)⁻¹ := by
  induction n with
  | zero =>
    have h := QCalculus.FigureEightStokesQSeries.qPoch_mul_invQPoch ℤ 0
    rw [QCalculus.FigureEightStokesQSeries.qPoch, Finset.prod_range_zero, one_mul] at h
    rw [h, map_one]
    simpa [qPochFin] using evals_monomial ρ κ 1 0
  | succ n ih =>
    have g := congrArg toC (QCalculus.FigureEightStokesQSeries.one_sub_mul_inv ℤ n)
    have s := QCalculus.FigureEightStokesQSeries.invQPoch_succ_mul ℤ n
    have e : QCalculus.FigureEightStokesQSeries.invQPoch ℤ (n + 1) = QCalculus.FigureEightStokesQSeries.invQPoch ℤ n *
        PowerSeries.invOfUnit (1 - PowerSeries.X ^ (n + 1)) (1 : ℤˣ) := by
      linear_combination (PowerSeries.invOfUnit (1 - PowerSeries.X ^ (n + 1)) (1 : ℤˣ)) * s -
        QCalculus.FigureEightStokesQSeries.invQPoch ℤ (n + 1) * QCalculus.FigureEightStokesQSeries.one_sub_mul_inv ℤ n
    rw [map_mul, map_one, map_sub, map_one, map_pow, toC, PowerSeries.map_X] at g
    have r := evals_mul hρ hκ ih (evals_geometric hρ h1 hκ n g)
    rw [e, map_mul, pow_succ]
    convert r using 1
    · rfl
    · rw [pow_succ]
    · rw [qPochFin, qPochFin, Finset.prod_range_succ, mul_inv, pow_succ']


end QOU.QCalculus.FigureEightResurgence
