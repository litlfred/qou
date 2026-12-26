import QOU.Transcendental.Observations.CoulombSpectrum.AtomNonneg

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombSpectrum: `ae_level`

One archimedean statement of `QOU.Transcendental.Observations.CoulombSpectrum`.

Archimedean step: T3 ae_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

/-- **Below zero there are only the levels.** -/
theorem ae_level (hκ : κ ≠ 0) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) :
    ∀ᵐ E ∂μ, E ∈ range (level ℓ β) ∨ 0 ≤ E := by
  set N : Set ℝ := {E | E ∉ range (level ℓ β) ∧ E < 0 ∧ 0 < E + (β ^ 2 + κ ^ 2)} with hN
  have key : μ N = 0 := by
    refine measure_null_of_locally_null N fun E hE => ?_
    obtain ⟨h1, h2, h3⟩ := hE
    set q := √(-E) with hq'
    have hq : 0 < q := Real.sqrt_pos.2 (by linarith)
    have hqE : q ^ 2 = -E := Real.sq_sqrt (by linarith)
    have hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β := by
      intro n hn
      refine h1 ⟨n, ?_⟩
      have : scale ℓ β n = q := by unfold scale; rw [← hn, mul_div_cancel_right₀ _ (by positivity)]
      unfold level; rw [this, hqE, neg_neg]
    obtain ⟨ρ, hρ, hb⟩ := defect_bounded_below (κ := κ) hκ hq hn
    have hs : β ^ 2 + κ ^ 2 - q ^ 2 = E + (β ^ 2 + κ ^ 2) := by rw [hqE]; ring
    rw [hs] at hb
    set s := E + (β ^ 2 + κ ^ 2) with hsd
    have hg := h.gap s⁻¹ (s⁻¹ * ρ) fun v => by
      have e : green (toL2 ℓ β κ) v - s⁻¹ • v = -(s⁻¹ • (v - s • green (toL2 ℓ β κ) v)) := by
        rw [smul_sub, smul_smul, inv_mul_cancel₀ h3.ne', one_smul, neg_sub]
      rw [e, norm_neg, norm_smul, Real.norm_of_nonneg (inv_pos.2 h3).le, mul_assoc]
      exact mul_le_mul_of_nonneg_left (hb v) (inv_pos.2 h3).le
    refine ⟨{E' | |(E' + (β ^ 2 + κ ^ 2))⁻¹ - s⁻¹| < s⁻¹ * ρ}, mem_nhdsWithin_of_mem_nhds ?_, ?_⟩
    · have ha : ContinuousAt (fun E' : ℝ => E' + (β ^ 2 + κ ^ 2)) E := by fun_prop
      have hc : ContinuousAt (fun E' : ℝ => |(E' + (β ^ 2 + κ ^ 2))⁻¹ - s⁻¹|) E :=
        ((ha.inv₀ h3.ne').sub continuousAt_const).abs
      refine hc.eventually_lt continuousAt_const ?_
      rw [← hsd, sub_self, abs_zero]
      exact mul_pos (inv_pos.2 h3) hρ
    · rw [ae_iff] at hg
      simpa only [not_le] using hg
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 key, h.pos] with E h1 h2
  by_contra hc
  push_neg at hc
  exact h1 ⟨hc.1, hc.2, h2⟩

end QOU.Transcendental.Observations.CoulombSpectrum
