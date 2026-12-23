import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.BranchHasDerivAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SteinbergMainEqInverted
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.IsOpenNotCutSet

/-!
# `LiWangRegulatorPeriods`, step 11 of 51: `steinbergSection_hasDerivAt`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 steinbergSection_hasDerivAt
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The section is flat: `d log steinbergSection =
    -b dz/(2πi z)` along a continuous logarithm `B` of `1 - z`. -/
theorem steinbergSection_hasDerivAt {B : ℂ → ℂ} {y : ℂ} (h0 : y ≠ 0) (hB : ContinuousAt B y)
    (h : ∀ᶠ z in 𝓝 y, exp (B z) = 1 - z) :
    HasDerivAt (fun z => steinbergSection z (B z)) (steinbergSection y (B y) * (-(B y) /
        (2 * Real.pi * I * y))) y := by
  have hy := h.self_of_nhds
  have h1 : 1 - y ≠ 0 := by rw [← hy]; exact exp_ne_zero _
  have hI := two_pi_I_ne
  by_cases hc : y ∈ notCut
  · set n := wind y (B y) with hn
    have s1 : 1 - y ∈ slitPlane := by
      rcases mem_notCut_iff.1 hc with h | h
      · exact Or.inr (by simpa using h)
      · exact Or.inl (by simpa using h)
    have hw : ∀ᶠ z in 𝓝 y, wind z (B z) = n := by
      have hC : ContinuousAt (fun z => log (1 - z) + n * (2 * Real.pi * I)) y :=
        ((continuousAt_const.sub continuousAt_id).clog s1).add continuousAt_const
      have e : ∀ᶠ z in 𝓝 y, exp (log (1 - z) + n * (2 * Real.pi * I)) = 1 - z := by
        filter_upwards [isOpen_ne.mem_nhds (sub_ne_zero.1 h1).symm] with z hz
        rw [exp_add, exp_int_mul_two_pi_mul_I, mul_one, exp_log (sub_ne_zero.2 (Ne.symm hz))]
      have a1 := branch_eq hB (continuousAt_const.sub continuousAt_id) h
      have a2 := branch_eq hC (continuousAt_const.sub continuousAt_id) e
      filter_upwards [a1, a2] with z h3 h4
      refine wind_eq ?_
      have h5 := wind_spec hy
      rw [h4, h3, h5]
    have hE : (fun z => steinbergSection z (B z)) =ᶠ[𝓝 y] fun z => exp (cLiTwoExt z / (2 * Real.pi * I))
        * z ^ (-n) := by
      filter_upwards [hw, isOpen_notCut_set.mem_nhds hc] with z h3 h4
      rw [steinbergSection, if_pos (mem_notCut_iff.1 h4), steinbergMain, h3]
    have d1 := ((hasDerivAt_cLiTwoExt' hc h0).div_const (2 * Real.pi * I)).cexp.mul (hasDerivAt_zpow (-n) y
        (Or.inl h0))
    refine (d1.congr_of_eventuallyEq hE).congr_deriv ?_
    have hv : steinbergSection y (B y) = _ := hE.self_of_nhds
    rw [hv]
    have h5 := wind_spec hy
    rw [← hn] at h5
    rw [h5, zpow_sub_one₀ h0]; push_cast
    field_simp; ring
  · have hre : y.im = 0 ∧ 1 ≤ y.re := by
      rw [mem_notCut_iff] at hc; push_neg at hc; exact hc
    have hre1 : 1 < y.re := lt_of_le_of_ne hre.2 fun e => h1 (by apply Complex.ext <;> simp [← e, hre.1])
    have sy : y ∈ slitPlane := Or.inl (by linarith)
    have hE : (fun z => steinbergSection z (B z)) =ᶠ[𝓝 y] fun z => steinbergInverted z (B z) := by
      filter_upwards [(isOpen_lt continuous_const continuous_re).mem_nhds hre1, h] with z h3 h4
      unfold steinbergSection
      split_ifs with h5
      · refine steinbergMain_eq_inverted ?_ h4
        rcases mem_notCut_iff.1 h5 with h | h
        · exact h
        · exact absurd h (not_lt.2 (le_of_lt h3))
      · rfl
    have hinv : y⁻¹.re < 1 := by
      have : y = (y.re : ℂ) := by apply Complex.ext <;> simp [hre.1]
      rw [this, ← ofReal_inv, ofReal_re]; exact inv_lt_one_of_one_lt₀ hre1
    have s2 : 1 - y⁻¹ ∈ slitPlane := Or.inl (by simp only [sub_re, one_re]; linarith)
    have dB := branch_hasDerivAt hB ((hasDerivAt_id y).const_sub 1) h
    have dl := (hasDerivAt_id y).clog sy
    have di := hasDerivAt_inv h0
    have dl2 := (di.const_sub 1).clog s2
    have dL := (hasDerivAt_cLiTwoExt' (mem_notCut_iff.2 (Or.inr hinv)) (inv_ne_zero h0)).comp y di
    have d := (((((((dB.sub dl2).mul dl).sub ((dl.pow 2).div_const 2)).sub_const (Real.pi ^ 2 / 2 :
        ℂ)).add_const
      (Real.pi ^ 2 / 6 : ℂ)).add dL).neg.div_const (2 * Real.pi * I)).cexp
    refine (d.congr_of_eventuallyEq hE).congr_deriv ?_
    have hv : steinbergSection y (B y) = steinbergInverted y (B y) := hE.self_of_nhds
    rw [hv]
    change steinbergInverted y (B y) * (-((-1 / (1 - y) - -(-(y ^ 2)⁻¹) / (1 - y⁻¹)) * log y + (B y - log
        (1 - y⁻¹)) * (1 / y) -
      ((2 : ℕ) : ℂ) * log y ^ (2 - 1) * (1 / y) / 2 + -(log (1 - y⁻¹) / y⁻¹) * -(y ^ 2)⁻¹) /
          (2 * Real.pi * I)) = _
    congr 1
    have n1 := slitPlane_ne_zero s2
    have n2 : y - 1 ≠ 0 := fun e => h1 (by linear_combination -e)
    have e1 : -1 / (1 - y) - -(-(y ^ 2)⁻¹) / (1 - y⁻¹) = 1 / y := by
      have : 1 - y⁻¹ = (y - 1) / y := by field_simp
      rw [this]; field_simp; ring
    rw [e1]
    generalize log (1 - y⁻¹) = L
    generalize log y = l
    push_cast
    field_simp; ring

end QOU.MassTheory.LiWangRegulatorPeriods
