import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.EvenPartZero

/-!
# `FormCTwoLoopIndependence`: `evenPart_abs_le`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 evenPart_abs_le
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

theorem evenPart_abs_le {ħ : ℝ} (h0 : 0 < ħ) (h1 : ħ < 1) :
    |evenPart ħ| ≤ ħ * (2 * |ħ * Real.log ħ| + (2 * |Real.log 2| + 3 + Real.pi ^ 2) * ħ) := by
  have hπ3 := Real.pi_gt_three
  have hπ : ħ < Real.pi := by linarith
  have hcut := (deltaB3_jet_cut_unconditional ħ h0 hπ 0).1
  simp only [Finset.range_zero, Finset.sum_empty, sub_zero, zero_add, pow_one] at hcut
  set r := (2 * ħ / (2 * Real.pi)) ^ 2 with hr
  have hr0 : 0 ≤ r := sq_nonneg _
  have hr1 : r ≤ 1 / 9 := by
    have h : 2 * ħ / (2 * Real.pi) ≤ 1 / 3 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
    have h' : 0 ≤ 2 * ħ / (2 * Real.pi) := by positivity
    rw [hr]; nlinarith
  have hs : Real.pi ^ 2 * (2 * ħ) ^ 2 / 72 * r / (1 - r) ≤ Real.pi ^ 2 * ħ ^ 2 := by
    rw [div_le_iff₀ (by linarith)]
    have : 0 ≤ Real.pi ^ 2 * ħ ^ 2 := by positivity
    nlinarith
  have hsplit : evenPart ħ = 2 * ħ ^ 2 * (Real.log 2 + Real.log ħ - 3 / 2) +
      (deltaB3 (Real.exp ħ) - mainPart (2 * ħ)) := by
    have hjet : (jetCoeff 3 : ℝ) = -1 / 12 := by
      norm_num [jetCoeff, bernoulli_one, Nat.factorial]
    have h := deltaB3_eq_odd_add_even h0 hπ
    rw [h, mainPart, hjet, oddPart, ← Real.log_mul two_ne_zero h0.ne']
    ring
  have hmain : |2 * ħ ^ 2 * (Real.log 2 + Real.log ħ - 3 / 2)| ≤
      ħ * (2 * |ħ * Real.log ħ| + (2 * |Real.log 2| + 3) * ħ) := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * ħ ^ 2), abs_mul, abs_of_pos h0]
    have h1 : |Real.log 2 + Real.log ħ - 3 / 2| ≤ |Real.log 2| + |Real.log ħ| + 3 / 2 := by
      refine (abs_sub _ _).trans ?_
      have := abs_add_le (Real.log 2) (Real.log ħ)
      rw [abs_of_pos (by norm_num : (0 : ℝ) < 3 / 2)]; linarith
    have := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ 2 * ħ ^ 2)
    nlinarith
  rw [hsplit]
  refine (abs_add_le _ _).trans ?_
  have := hcut.trans hs
  nlinarith

end QOU.Archimedean.FormCTwoLoopIndependence
