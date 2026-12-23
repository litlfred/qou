/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance

/-!
# What must be subtracted from the two-loop defect to make it bar-invariant

For `0 < ħ < π`, `Δ_{B₃}(e^ħ) = [ (π²/3) ħ − (2/3) ħ³ ] + E(ħ)`, where `E` is invariant under
`ħ ↦ −ħ` and differentiable at `0`. The bracket is odd. With `t = 2ħ` it is `(π²/6) t − t³/12`, the
polynomial part of the genus-zero Chern–Simons free energy (Gopakumar–Vafa, hep-th/9811131, §3.1).
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

/-- The odd polynomial part, in `ħ = log q`. -/
noncomputable def oddPart (ħ : ℝ) : ℝ := Real.pi ^ 2 / 3 * ħ - 2 / 3 * ħ ^ 3

/-- The rest: a logarithmic term and a power series in `ħ²`. -/
noncomputable def evenPart (ħ : ℝ) : ℝ :=
  (2 * ħ) ^ 2 / 2 * (Real.log (2 * ħ) - 3 / 2) + ∑' m : ℕ, evenTerm (2 * ħ) m

theorem oddPart_neg (ħ : ℝ) : oddPart (-ħ) = -oddPart ħ := by unfold oddPart; ring

/-- **`E` is bar-invariant.** -/
theorem evenPart_neg (ħ : ℝ) : evenPart (-ħ) = evenPart ħ := by
  unfold evenPart
  rw [mul_neg, Real.log_neg_eq_log, neg_sq]
  congr 2; funext m
  unfold evenTerm
  rw [Even.neg_pow ⟨m + 2, by ring⟩]

theorem jetCoeff_three_real : (jetCoeff 3 : ℝ) = -1 / 12 := by
  norm_num [jetCoeff, bernoulli_one, Nat.factorial]

/-- **The splitting** of the defect into its odd and bar-invariant parts. -/
theorem deltaB3_eq_odd_add_even {ħ : ℝ} (h0 : 0 < ħ) (hπ : ħ < Real.pi) :
    deltaB3 (Real.exp ħ) = oddPart ħ + evenPart ħ := by
  haveI := blochDefectJetExpansion ħ h0 hπ
  have h := (hasSum_even ħ).tsum_eq
  unfold evenPart
  rw [h, mainPart, jetCoeff_three_real, oddPart]
  ring

theorem evenPart_zero : evenPart 0 = 0 := by
  simp [evenPart, evenTerm]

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
    have h := deltaB3_eq_odd_add_even h0 hπ
    rw [h, mainPart, jetCoeff_three_real, oddPart, ← Real.log_mul two_ne_zero h0.ne']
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

/-- **`E` is differentiable at the classical point.** -/
theorem evenPart_hasDerivAt : HasDerivAt evenPart 0 0 := by
  rw [hasDerivAt_iff_isLittleO_nhds_zero]
  simp only [zero_add, evenPart_zero, sub_zero, smul_zero]
  set g : ℝ → ℝ := fun x => 2 * |x * Real.log x| + (2 * |Real.log 2| + 3 + Real.pi ^ 2) * |x|
    with hg
  have hgc : Continuous g := by
    have := Real.continuous_mul_log
    rw [hg]; fun_prop
  have hg0 : Tendsto g (𝓝 0) (𝓝 0) := by
    have := hgc.tendsto 0
    simpa [hg] using this
  rw [Asymptotics.isLittleO_iff]
  intro c hc
  filter_upwards [hg0.eventually (Iio_mem_nhds hc), Ioo_mem_nhds (by norm_num : (-1 : ℝ) < 0)
    (by norm_num : (0 : ℝ) < 1)] with x hx hx1
  have key : |evenPart x| ≤ |x| * g x := by
    rcases lt_trichotomy x 0 with h | h | h
    · have := evenPart_abs_le (ħ := -x) (by linarith) (by linarith [hx1.1])
      have e : |-x * Real.log x| = |x * Real.log x| := by rw [neg_mul, abs_neg]
      rw [evenPart_neg, Real.log_neg_eq_log, e] at this
      rw [hg]; simp only []; rw [abs_of_neg h]; exact this
    · subst h; simp [evenPart_zero]
    · have := evenPart_abs_le h hx1.2
      rw [hg]; simp only []; rw [abs_of_pos h]; exact this
  rw [Real.norm_eq_abs, Real.norm_eq_abs, mul_comm c]
  exact key.trans (mul_le_mul_of_nonneg_left (le_of_lt hx) (abs_nonneg x))

end QOU.Archimedean.FormCTwoLoopIndependence
