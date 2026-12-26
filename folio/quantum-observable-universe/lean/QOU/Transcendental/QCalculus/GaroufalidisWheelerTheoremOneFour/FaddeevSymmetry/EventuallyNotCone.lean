/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevSymmetry.ConeDiv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `eventually_not_cone`

The symmetry of the quantum dilogarithm that exchanges the periods `1` and `τ`.

Archimedean step: T3 `eventually_not_cone`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

/-- Being off the cone is an open condition, jointly in the point and in `τ`. -/
theorem eventually_not_cone {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ y) :
    ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), ¬ LatCone p.2 p.1 := by
  have hb := sqrtBranch_re_pos h
  have hi := inv_sb_re_pos h
  have ha : ContinuousAt sqrtBranch τ := (analyticAt_id.cpow analyticAt_const h).continuousAt
  have h2 : ContinuousAt (fun p : ℂ × ℂ => sqrtBranch p.2) (y, τ) := ContinuousAt.comp (g := sqrtBranch) (f := Prod.snd) ha continuousAt_snd
  have h3 : ContinuousAt (fun p : ℂ × ℂ => (sqrtBranch p.2)⁻¹) (y, τ) := h2.inv₀ (sb_ne h)
  have h4 : ContinuousAt (fun p : ℂ × ℂ => p.1 / sqrtBranch p.2) (y, τ) := continuousAt_fst.div h2 (sb_ne h)
  obtain ⟨r, hr, hr1⟩ := exists_between (lt_min hb hi)
  have e1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), r < (sqrtBranch p.2).re :=
    (continuous_re.continuousAt.comp h2).eventually (lt_mem_nhds (hr1.trans_le (min_le_left _ _)))
  have e2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), r < ((sqrtBranch p.2)⁻¹).re :=
    (continuous_re.continuousAt.comp h3).eventually (lt_mem_nhds (hr1.trans_le (min_le_right _ _)))
  have e3 : ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), (p.1 / sqrtBranch p.2).re < (y / sqrtBranch τ).re + 1 :=
    (continuous_re.continuousAt.comp h4).eventually (gt_mem_nhds (by simp))
  have e4 : ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), p.2 ∈ slitPlane := continuousAt_snd.eventually (isOpen_slitPlane.mem_nhds h)
  obtain ⟨N, hN⟩ := exists_nat_gt (((y / sqrtBranch τ).re + 1) / r)
  have e5 : ∀ᶠ p : ℂ × ℂ in 𝓝 (y, τ), ∀ m ∈ Finset.range N, ∀ n ∈ Finset.range N, p.1 ≠ m + n * p.2 := by
    refine (Finset.eventually_all _).2 fun m _ => (Finset.eventually_all _).2 fun n _ => ?_
    have : IsOpen {p : ℂ × ℂ | p.1 ≠ m + n * p.2} := isOpen_ne_fun continuous_fst (by fun_prop)
    exact this.mem_nhds fun hm => hy ⟨m, n, hm⟩
  filter_upwards [e1, e2, e3, e4, e5] with p h1 h2 h3 h4 h5
  rintro ⟨m, n, hm⟩
  have h6 : (p.1 / sqrtBranch p.2).re = m * ((sqrtBranch p.2)⁻¹).re + n * (sqrtBranch p.2).re := by
    rw [hm, cone_div h4, add_re, ← ofReal_natCast, ← ofReal_natCast, re_ofReal_mul, re_ofReal_mul]
  rw [div_lt_iff₀ hr] at hN
  have hm0 : (0:ℝ) ≤ m := by positivity
  have hn0 : (0:ℝ) ≤ n := by positivity
  have a1 : (m:ℝ) * r ≤ m * ((sqrtBranch p.2)⁻¹).re := by gcongr
  have a2 : (n:ℝ) * r ≤ n * (sqrtBranch p.2).re := by gcongr
  have b1 : m < N := by
    have : (m:ℝ) * r < N * r := by nlinarith [mul_nonneg hn0 hr.le]
    exact_mod_cast lt_of_mul_lt_mul_right this hr.le
  have b2 : n < N := by
    have : (n:ℝ) * r < N * r := by nlinarith [mul_nonneg hm0 hr.le]
    exact_mod_cast lt_of_mul_lt_mul_right this hr.le
  exact h5 m (Finset.mem_range.2 b1) n (Finset.mem_range.2 b2) hm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
