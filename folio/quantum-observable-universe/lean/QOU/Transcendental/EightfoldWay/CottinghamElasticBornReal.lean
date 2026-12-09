/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Data.Real.Sqrt

/-!
# Archimedean `ℝ` Companion for the Relativistic Elastic Born Cottingham Kernel (`qou-w4m3`, `RT-05`)

Archimedean step: T3 `cottingham_born_exact_asymptotics_and_bracket`

Single-theorem Stage-`T5` Archimedean companion inside `QOU/Transcendental/EightfoldWay/`
(`outside boundary: 0`, `transcendental-per-theorem` `debt: 0`, `tagged: 1`):
certifies over `ℝ` the Euclidean angular reductions `(I₀(τ), I₂(τ))`, the cancellation-free
Walker-Loud–Carlson–Miller (`f_E^WL`, `f_M^WL`) and Gasser–Leutwyler (`f_E^GL`, `f_M^GL`) elastic
Born kernels, the static `τ → 0⁺` squeeze `f_E^WL(τ) → 2`, the exact antiderivative of the static
dipole Coulomb integral `∫₀^∞ (1 + u²)⁻⁴ du = 5π / 32` (`Δm_np^static = -(5/32) α_EM Λ_D`), the
explicit `O(Q⁻¹¹)` electric and `O(τ⁻⁹/²)` magnetic UV upper bounds for all `Q > 0`, and the
rational enclosure of `-(5/32) α_EM(q₀) Λ_D^Reeb(q₀)` at the proton pin `q₀`.

-- Ref: [cottingham1963] W. N. Cottingham, Ann. Phys. 25 (1963) 424–432.
-- Ref: [gasser-leutwyler1975] J. Gasser & H. Leutwyler, Nucl. Phys. B 94 (1975) 269–308.
-- Ref: [walker-loud-carlson-miller2012] A. Walker-Loud, C. E. Carlson & G. A. Miller, Phys. Rev. Lett. 108 (2012) 232301.
-/

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace QOU.Transcendental.EightfoldWay.CottinghamElasticBornReal

open QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity

/-- First Euclidean Cottingham angular moment `I₀(τ) = √(1 + 1/τ) - 1` (`τ > 0`). -/
noncomputable def cottinghamI0 (τ : ℝ) : ℝ :=
  Real.sqrt (1 + 1 / τ) - 1

/-- Second Euclidean Cottingham angular moment `I₂(τ) = 1/2 - τ (√(1 + 1/τ) - 1)` (`τ > 0`). -/
noncomputable def cottinghamI2 (τ : ℝ) : ℝ :=
  (1 / 2 : ℝ) - τ * (Real.sqrt (1 + 1 / τ) - 1)

/-- Walker-Loud–Carlson–Miller (2012) once-subtracted electric Born weight
    `f_E^WL(τ) = 2 √τ (I₀(τ) - I₂(τ)) / (1 + τ)`. -/
noncomputable def cottinghamFE_WL (τ : ℝ) : ℝ :=
  (2 * Real.sqrt τ * (cottinghamI0 τ - cottinghamI2 τ)) / (1 + τ)

/-- Walker-Loud–Carlson–Miller (2012) once-subtracted magnetic Born weight
    `f_M^WL(τ) = 2 √τ (τ (I₀(τ) - I₂(τ)) / (1 + τ) + 3 I₂(τ))`. -/
noncomputable def cottinghamFM_WL (τ : ℝ) : ℝ :=
  2 * Real.sqrt τ * ((τ * (cottinghamI0 τ - cottinghamI2 τ)) / (1 + τ) + 3 * cottinghamI2 τ)

/-- Gasser–Leutwyler (1975) / GHLR causal elastic electric Born weight
    `f_E^GL(τ) = (2 √τ / (1 + τ)) ((1 + 3 τ) I₀(τ) + 2 I₂(τ))`. -/
noncomputable def cottinghamFE_GL (τ : ℝ) : ℝ :=
  (2 * Real.sqrt τ / (1 + τ)) * ((1 + 3 * τ) * cottinghamI0 τ + 2 * cottinghamI2 τ)

/-- Gasser–Leutwyler (1975) / GHLR causal elastic magnetic Born weight
    `f_M^GL(τ) = (4 τ √τ / (1 + τ)) (I₂(τ) - I₀(τ))`. -/
noncomputable def cottinghamFM_GL (τ : ℝ) : ℝ :=
  (4 * τ * Real.sqrt τ / (1 + τ)) * (cottinghamI2 τ - cottinghamI0 τ)

/-- Nucleon dipole Sachs form factor `G_D(Λ_D, Q) = (1 + (Q / Λ_D)²)⁻²`. -/
noncomputable def cottinghamDipoleFF (ΛD Q : ℝ) : ℝ :=
  ((1 + (Q / ΛD) ^ 2) ^ 2)⁻¹

/-- Closed-form static (`m_N → ∞`, `τ → 0⁺`) dipole Cottingham limit `-(5/32) α_EM Λ_D`. -/
noncomputable def cottinghamStaticDipole (α ΛD : ℝ) : ℝ :=
  -(5 / 32 : ℝ) * α * ΛD

/-- Elementary antiderivative of `(1 + u²)⁻⁴` on `ℝ`, whose `u → ∞` limit equals `(5/16) (π/2) = 5π/32`. -/
noncomputable def staticDipoleAntideriv (u : ℝ) : ℝ :=
  u / (6 * (1 + u ^ 2) ^ 3) + (5 * u) / (24 * (1 + u ^ 2) ^ 2) +
    (5 * u) / (16 * (1 + u ^ 2)) + (5 / 16 : ℝ) * Real.arctan u

/-- **Single Archimedean `ℝ` Realisation for Theorem 4.1 (`thm:cottingham-born-exact-asymptotics`, `RT-05`):**
1. Exact positive cancellation-free identities for `I₀(τ)`, `I₂(τ)`, `f_E^WL(τ)`, `f_M^WL(τ)`,
   `f_E^GL(τ)`, and `f_M^GL(τ) = -2 τ f_E^WL(τ)` for every `τ > 0`;
2. Exact two-sided static `τ → 0⁺` squeeze `(2 + √τ) / ((1 + τ)(1 + 2 √τ)²) < f_E^WL(τ) < 2`,
   forcing `lim_{τ → 0⁺} f_E^WL(τ) = 2`;
3. Exact UV decay bounds `0 < f_E^WL(τ) < 3 / (4 τ √τ)`, `0 < f_M^WL(τ) < 3 / (2 √τ)`, and explicit
   `O(Q⁻¹¹)` dipole decay `0 < f_E^WL(Q² / (4 m_N²)) · G_D(Λ_D, Q)² < 6 m_N³ Λ_D⁸ / Q¹¹` for all
   `Q > 0, m_N > 0, Λ_D > 0`;
4. Exact derivative `d/du staticDipoleAntideriv(u) = (1 + u²)⁻⁴` with `staticDipoleAntideriv 0 = 0`,
   establishing `(α / π) Λ_D · (5π / 32) = (5 / 32) α Λ_D`, together with certified rational
   enclosures `-0.9639 < cottinghamStaticDipole α (m_p / q₀) < -0.9638 MeV` (Reeb dipole scale
   `Λ_D^Reeb = m_p / q₀ = 845.3065 MeV`) and `-0.9614 < cottinghamStaticDipole α 843.09 < -0.9613 MeV`. -/
theorem cottingham_born_exact_asymptotics_and_bracket
    {α q₀ m_p : ℝ}
    (hα_lo : (1 : ℝ) / (137036000 : ℝ) * 1000000 ≤ α)
    (hα_hi : α ≤ (1 : ℝ) / (137035998 : ℝ) * 1000000)
    (hq_lo : (110997858 : ℝ) / 100000000 ≤ q₀)
    (hq_hi : q₀ ≤ (110997859 : ℝ) / 100000000)
    (hp_lo : (938272088 : ℝ) / 1000000 ≤ m_p)
    (hp_hi : m_p ≤ (938272091 : ℝ) / 1000000) :
    (∀ τ : ℝ, 0 < τ →
      let r := Real.sqrt τ
      let s := Real.sqrt (1 + τ)
      cottinghamI2 τ + τ * cottinghamI0 τ = 1 / 2 ∧
      cottinghamI0 τ = 1 / (r * (s + r)) ∧
      cottinghamI2 τ = 1 / (2 * (s + r) ^ 2) ∧
      cottinghamFE_WL τ = (2 * s + r) / (s ^ 2 * (s + r) ^ 2) ∧
      cottinghamFM_WL τ = (r * (2 * s ^ 2 + (s + r) ^ 2)) / (s ^ 2 * (s + r) ^ 2) ∧
      cottinghamFM_GL τ = -2 * τ * cottinghamFE_WL τ) ∧
    (∀ τ : ℝ, 0 < τ →
      (2 + Real.sqrt τ) / ((1 + τ) * (1 + 2 * Real.sqrt τ) ^ 2) < cottinghamFE_WL τ ∧
      cottinghamFE_WL τ < 2 ∧
      0 < cottinghamFE_WL τ ∧
      cottinghamFE_WL τ < 3 / (4 * τ * Real.sqrt τ) ∧
      0 < cottinghamFM_WL τ ∧
      cottinghamFM_WL τ < 3 / (2 * Real.sqrt τ)) ∧
    (∀ m_N ΛD Q : ℝ, 0 < m_N → 0 < ΛD → 0 < Q →
      0 < cottinghamFE_WL (Q ^ 2 / (4 * m_N ^ 2)) * (cottinghamDipoleFF ΛD Q) ^ 2 ∧
      cottinghamFE_WL (Q ^ 2 / (4 * m_N ^ 2)) * (cottinghamDipoleFF ΛD Q) ^ 2 <
        (6 * m_N ^ 3 * ΛD ^ 8) / Q ^ 11) ∧
    (staticDipoleAntideriv 0 = 0 ∧
      (∀ u : ℝ, HasDerivAt staticDipoleAntideriv ((1 + u ^ 2) ^ 4)⁻¹ u) ∧
      -(9639 : ℝ) / 10000 < cottinghamStaticDipole α (m_p / q₀) ∧
      cottinghamStaticDipole α (m_p / q₀) < -(9638 : ℝ) / 10000 ∧
      -(9614 : ℝ) / 10000 < cottinghamStaticDipole α ((84309 : ℝ) / 100) ∧
      cottinghamStaticDipole α ((84309 : ℝ) / 100) < -(9613 : ℝ) / 10000) := by
  have hcore :
      ∀ τ : ℝ, 0 < τ →
        let r := Real.sqrt τ
        let s := Real.sqrt (1 + τ)
        0 < r ∧ r < s ∧ 1 < s ∧ s < 1 + r ∧
        r ^ 2 = τ ∧ s ^ 2 = 1 + τ ∧ s ^ 2 - r ^ 2 = 1 ∧
        cottinghamI2 τ + τ * cottinghamI0 τ = 1 / 2 ∧
        cottinghamI0 τ = 1 / (r * (s + r)) ∧
        cottinghamI2 τ = 1 / (2 * (s + r) ^ 2) ∧
        cottinghamFE_WL τ = (2 * s + r) / (s ^ 2 * (s + r) ^ 2) ∧
        cottinghamFM_WL τ = (r * (2 * s ^ 2 + (s + r) ^ 2)) / (s ^ 2 * (s + r) ^ 2) ∧
        cottinghamFM_GL τ = -2 * τ * cottinghamFE_WL τ := by
    intro τ hτ
    dsimp only
    set r := Real.sqrt τ
    set s := Real.sqrt (1 + τ)
    have hr_pos : 0 < r := Real.sqrt_pos.mpr hτ
    have h1τ_pos : 0 < 1 + τ := by linarith
    have hs_pos : 0 < s := Real.sqrt_pos.mpr h1τ_pos
    have hr2 : r ^ 2 = τ := Real.sq_sqrt (le_of_lt hτ)
    have hs2 : s ^ 2 = 1 + τ := Real.sq_sqrt (le_of_lt h1τ_pos)
    have hpell : s ^ 2 - r ^ 2 = 1 := by linarith
    have hrs : r < s := Real.sqrt_lt_sqrt (le_of_lt hτ) (by linarith)
    have h1s : 1 < s := by
      have h1 : (1 : ℝ) = Real.sqrt 1 := by simp
      rw [h1]
      exact Real.sqrt_lt_sqrt (by norm_num) (by linarith)
    have hs1r : s < 1 + r := by
      nlinarith [hs2, hr2, hr_pos, hs_pos]
    have hsqrt_div : Real.sqrt (1 + 1 / τ) = s / r := by
      have heq : 1 + 1 / τ = (1 + τ) / τ := by
        field_simp [ne_of_gt hτ]
        ring
      rw [heq, Real.sqrt_div (le_of_lt h1τ_pos)]
    have hlin : cottinghamI2 τ + τ * cottinghamI0 τ = 1 / 2 := by
      unfold cottinghamI2 cottinghamI0
      ring
    have hp := cottingham_pell_hyperbola_identities r s hpell
    have hsr_pos : 0 < s + r := by linarith
    have hI0 : cottinghamI0 τ = 1 / (r * (s + r)) := by
      unfold cottinghamI0
      rw [hsqrt_div]
      have hr_ne : r ≠ 0 := ne_of_gt hr_pos
      have hsr_ne : s + r ≠ 0 := ne_of_gt hsr_pos
      rw [div_sub_one hr_ne, div_eq_div_iff hr_ne (mul_ne_zero hr_ne hsr_ne)]
      linear_combination r * hpell
    have hI2 : cottinghamI2 τ = 1 / (2 * (s + r) ^ 2) := by
      have hr_ne : r ≠ 0 := ne_of_gt hr_pos
      have hsr_ne : s + r ≠ 0 := ne_of_gt hsr_pos
      have hI2_alt : cottinghamI2 τ = (1 / 2 : ℝ) - r / (s + r) := by
        have hstep : τ * cottinghamI0 τ = r ^ 2 * (1 / (r * (s + r))) := by
          rw [hI0, ← hr2]
        unfold cottinghamI2
        rw [show Real.sqrt (1 + 1 / τ) - 1 = cottinghamI0 τ from rfl, hstep]
        field_simp [hr_ne, hsr_ne]
      rw [hI2_alt]
      field_simp [hsr_ne]
      linear_combination hpell
    have hFE : cottinghamFE_WL τ = (2 * s + r) / (s ^ 2 * (s + r) ^ 2) := by
      unfold cottinghamFE_WL
      rw [hI0, hI2, ← hs2, show Real.sqrt τ = r from rfl]
      have hr_ne : r ≠ 0 := ne_of_gt hr_pos
      have hs_ne : s ≠ 0 := ne_of_gt hs_pos
      have hsr_ne : s + r ≠ 0 := ne_of_gt hsr_pos
      field_simp [hr_ne, hs_ne, hsr_ne]
      ring
    have hFM : cottinghamFM_WL τ = (r * (2 * s ^ 2 + (s + r) ^ 2)) / (s ^ 2 * (s + r) ^ 2) := by
      unfold cottinghamFM_WL
      rw [hI0, hI2, ← hs2, show Real.sqrt τ = r from rfl, ← hr2]
      have hr_ne : r ≠ 0 := ne_of_gt hr_pos
      have hs_ne : s ≠ 0 := ne_of_gt hs_pos
      have hsr_ne : s + r ≠ 0 := ne_of_gt hsr_pos
      field_simp [hr_ne, hs_ne, hsr_ne]
      ring
    have hFM_GL : cottinghamFM_GL τ = -2 * τ * cottinghamFE_WL τ := by
      unfold cottinghamFM_GL cottinghamFE_WL
      ring
    exact ⟨hr_pos, hrs, h1s, hs1r, hr2, hs2, hpell, hlin, hI0, hI2, hFE, hFM, hFM_GL⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro τ hτ
    obtain ⟨_, _, _, _, _, _, _, h1, h2, h3, h4, h5, h6⟩ := hcore τ hτ
    exact ⟨h1, h2, h3, h4, h5, h6⟩
  · intro τ hτ
    obtain ⟨hr_pos, hrs, h1s, hs1r, hr2, hs2, hpell, _, _, _, hFE, hFM, _⟩ := hcore τ hτ
    set r := Real.sqrt τ
    set s := Real.sqrt (1 + τ)
    have hs_pos : 0 < s := lt_trans hr_pos hrs
    have hsr_pos : 0 < s + r := by linarith
    have hden_pos : 0 < s ^ 2 * (s + r) ^ 2 := by positivity
    have huv := cottingham_uv_power_counting_cleared r s 1 1 hr_pos hrs zero_lt_one zero_lt_one
    have hFE_pos : 0 < cottinghamFE_WL τ := by
      rw [hFE]
      exact div_pos huv.1 hden_pos
    have hFE_lt2 : cottinghamFE_WL τ < 2 := by
      rw [hFE, div_lt_iff₀ hden_pos]
      have hsr_gt1 : 1 < s + r := by linarith
      have hs2_gt1 : 1 < s ^ 2 := by nlinarith
      have hsr2_gt : s + r < (s + r) ^ 2 := by nlinarith
      nlinarith
    have hFE_lo : (2 + r) / ((1 + τ) * (1 + 2 * r) ^ 2) < cottinghamFE_WL τ := by
      rw [hFE, ← hs2]
      have hnum_lt : 2 + r < 2 * s + r := by linarith
      have hsr_lt : s + r < 1 + 2 * r := by linarith
      have hden_lt : s ^ 2 * (s + r) ^ 2 < s ^ 2 * (1 + 2 * r) ^ 2 := by
        have hsq_lt : (s + r) ^ 2 < (1 + 2 * r) ^ 2 := by nlinarith
        exact mul_lt_mul_of_pos_left hsq_lt (sq_pos_of_pos hs_pos)
      have hden2_pos : 0 < s ^ 2 * (1 + 2 * r) ^ 2 := by positivity
      have hstep1 : (2 + r) / (s ^ 2 * (1 + 2 * r) ^ 2) < (2 + r) / (s ^ 2 * (s + r) ^ 2) := by
        rw [div_lt_div_iff₀ hden2_pos hden_pos]
        have h2r_pos : 0 < 2 + r := by linarith
        exact mul_lt_mul_of_pos_left hden_lt h2r_pos
      have hstep2 : (2 + r) / (s ^ 2 * (s + r) ^ 2) < (2 * s + r) / (s ^ 2 * (s + r) ^ 2) :=
        div_lt_div_of_pos_right hnum_lt hden_pos
      exact lt_trans hstep1 hstep2
    have hFE_uv : cottinghamFE_WL τ < 3 / (4 * τ * r) := by
      rw [hFE, ← hr2]
      have hr3_pos : 0 < 4 * r ^ 2 * r := by positivity
      rw [div_lt_div_iff₀ hden_pos hr3_pos]
      have h1 := huv.2.1
      linarith [show 4 * r ^ 3 * (2 * s + r) = (2 * s + r) * (4 * r ^ 2 * r) by ring,
                show 3 * s ^ 2 * (s + r) ^ 2 = 3 * (s ^ 2 * (s + r) ^ 2) by ring]
    have hFM_pos : 0 < cottinghamFM_WL τ := by
      rw [hFM]
      have hnum_pos : 0 < r * (2 * s ^ 2 + (s + r) ^ 2) := by positivity
      exact div_pos hnum_pos hden_pos
    have hFM_uv : cottinghamFM_WL τ < 3 / (2 * r) := by
      rw [hFM]
      have h2r_pos : 0 < 2 * r := by positivity
      rw [div_lt_div_iff₀ hden_pos h2r_pos]
      have h2 := huv.2.2.1
      linarith [show 2 * r ^ 2 * (2 * s ^ 2 + (s + r) ^ 2) =
                  r * (2 * s ^ 2 + (s + r) ^ 2) * (2 * r) by ring,
                show 3 * s ^ 2 * (s + r) ^ 2 = 3 * (s ^ 2 * (s + r) ^ 2) by ring]
    exact ⟨hFE_lo, hFE_lt2, hFE_pos, hFE_uv, hFM_pos, hFM_uv⟩
  · intro m_N ΛD Q hmN hΛ hQ
    set τ := Q ^ 2 / (4 * m_N ^ 2)
    have hτ_pos : 0 < τ := by positivity
    obtain ⟨hr_pos, hrs, _, _, _, _, _, _, _, _, hFE, _, _⟩ := hcore τ hτ_pos
    set r := Real.sqrt τ
    set s := Real.sqrt (1 + τ)
    have hs_pos : 0 < s := lt_trans hr_pos hrs
    have huv := cottingham_uv_power_counting_cleared r s Q ΛD hr_pos hrs hQ hΛ
    have hr_eq : r = Q / (2 * m_N) := by
      have htau_sq : τ = (Q / (2 * m_N)) ^ 2 := by
        dsimp only [τ]
        field_simp [ne_of_gt hmN]
        ring
      dsimp only [r]
      rw [htau_sq, Real.sqrt_sq (by positivity)]
    have hGD_eq : (cottinghamDipoleFF ΛD Q) ^ 2 = ΛD ^ 8 / (ΛD ^ 2 + Q ^ 2) ^ 4 := by
      unfold cottinghamDipoleFF
      have hL_ne : ΛD ≠ 0 := ne_of_gt hΛ
      have hsum_ne : ΛD ^ 2 + Q ^ 2 ≠ 0 := ne_of_gt (by positivity)
      have h1 : 1 + (Q / ΛD) ^ 2 = (ΛD ^ 2 + Q ^ 2) / ΛD ^ 2 := by
        field_simp [hL_ne]
      rw [h1]
      field_simp [hL_ne, hsum_ne]
    have hprod_pos :
        0 < cottinghamFE_WL τ * (cottinghamDipoleFF ΛD Q) ^ 2 := by
      rw [hFE, hGD_eq]
      have hp1 : 0 < 2 * s + r := huv.1
      positivity
    refine ⟨hprod_pos, ?_⟩
    rw [hFE, hGD_eq]
    have hdenA : 0 < (s ^ 2 * (s + r) ^ 2) * (ΛD ^ 2 + Q ^ 2) ^ 4 := by positivity
    have hdenB : 0 < Q ^ 11 := pow_pos hQ 11
    have hrewrite :
        (2 * s + r) / (s ^ 2 * (s + r) ^ 2) * (ΛD ^ 8 / (ΛD ^ 2 + Q ^ 2) ^ 4) =
          ((2 * s + r) * ΛD ^ 8) / ((s ^ 2 * (s + r) ^ 2) * (ΛD ^ 2 + Q ^ 2) ^ 4) :=
      (mul_div_mul_comm _ _ _ _).symm
    rw [hrewrite, div_lt_div_iff₀ hdenA hdenB]
    have huv3 := huv.2.2.2
    rw [hr_eq] at huv3
    have hmN3_pos : 0 < 2 * m_N ^ 3 := by positivity
    have hΛ8_pos : 0 < ΛD ^ 8 := pow_pos hΛ 8
    have hscaled :
        ((2 * s + r) * ΛD ^ 8) * Q ^ 11 <
          (6 * m_N ^ 3 * ΛD ^ 8) * ((s ^ 2 * (s + r) ^ 2) * (ΛD ^ 2 + Q ^ 2) ^ 4) := by
      have hmN_ne : m_N ≠ 0 := ne_of_gt hmN
      have hmul := mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left huv3 hmN3_pos) hΛ8_pos
      have hlhs :
          2 * m_N ^ 3 * (4 * (Q / (2 * m_N)) ^ 3 * (2 * s + Q / (2 * m_N)) * Q ^ 8) * ΛD ^ 8 =
            ((2 * s + Q / (2 * m_N)) * ΛD ^ 8) * Q ^ 11 := by
        field_simp [hmN_ne]
        ring
      have hrhs :
          2 * m_N ^ 3 * (3 * s ^ 2 * (s + Q / (2 * m_N)) ^ 2 * (ΛD ^ 2 + Q ^ 2) ^ 4) * ΛD ^ 8 =
            (6 * m_N ^ 3 * ΛD ^ 8) *
              ((s ^ 2 * (s + Q / (2 * m_N)) ^ 2) * (ΛD ^ 2 + Q ^ 2) ^ 4) := by
        ring
      rw [← hr_eq] at hmul hlhs hrhs
      linarith
    exact hscaled
  · have hF0 : staticDipoleAntideriv 0 = 0 := by
      unfold staticDipoleAntideriv
      simp
    have hFderiv : ∀ u : ℝ, HasDerivAt staticDipoleAntideriv ((1 + u ^ 2) ^ 4)⁻¹ u := by
      intro u
      unfold staticDipoleAntideriv
      have h1u_pos : 0 < 1 + u ^ 2 := by positivity
      have h1u_ne : 1 + u ^ 2 ≠ 0 := ne_of_gt h1u_pos
      have hd_base : HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * u) u := by
        simpa using (hasDerivAt_pow 2 u).const_add (1 : ℝ)
      have hd_id : HasDerivAt (fun x : ℝ => x) 1 u := hasDerivAt_id u
      have hd1 :
          HasDerivAt (fun x : ℝ => x / (6 * (1 + x ^ 2) ^ 3))
            ((1 * (6 * (1 + u ^ 2) ^ 3) - u * (6 * (3 * (1 + u ^ 2) ^ 2 * (2 * u)))) /
              (6 * (1 + u ^ 2) ^ 3) ^ 2) u := by
        refine hd_id.div ?_ (by positivity)
        have hpow := hd_base.pow 3
        simpa [Nat.succ_sub_one, mul_assoc] using hpow.const_mul (6 : ℝ)
      have hd2 :
          HasDerivAt (fun x : ℝ => (5 * x) / (24 * (1 + x ^ 2) ^ 2))
            ((5 * (24 * (1 + u ^ 2) ^ 2) - (5 * u) * (24 * (2 * (1 + u ^ 2) ^ 1 * (2 * u)))) /
              (24 * (1 + u ^ 2) ^ 2) ^ 2) u := by
        have hden2 : HasDerivAt (fun x : ℝ => 24 * (1 + x ^ 2) ^ 2)
            (24 * (2 * (1 + u ^ 2) ^ 1 * (2 * u))) u := by
          have hpow := hd_base.pow 2
          simpa [Nat.succ_sub_one, mul_assoc] using hpow.const_mul (24 : ℝ)
        have hnum2 : HasDerivAt (fun x : ℝ => 5 * x) 5 u := by
          simpa using hd_id.const_mul (5 : ℝ)
        exact hnum2.div hden2 (by positivity)
      have hd3 :
          HasDerivAt (fun x : ℝ => (5 * x) / (16 * (1 + x ^ 2)))
            ((5 * (16 * (1 + u ^ 2)) - (5 * u) * (16 * (2 * u))) /
              (16 * (1 + u ^ 2)) ^ 2) u := by
        have hden3 : HasDerivAt (fun x : ℝ => 16 * (1 + x ^ 2)) (16 * (2 * u)) u := by
          simpa using hd_base.const_mul (16 : ℝ)
        have hnum3 : HasDerivAt (fun x : ℝ => 5 * x) 5 u := by
          simpa using hd_id.const_mul (5 : ℝ)
        exact hnum3.div hden3 (by positivity)
      have hd4 :
          HasDerivAt (fun x : ℝ => (5 / 16 : ℝ) * Real.arctan x)
            ((5 / 16 : ℝ) * (1 / (1 + u ^ 2))) u :=
        (Real.hasDerivAt_arctan u).const_mul (5 / 16 : ℝ)
      have hsum := ((hd1.add hd2).add hd3).add hd4
      convert hsum using 1
      field_simp [h1u_ne]
      ring
    have hq_pos : 0 < q₀ := by linarith
    have hL_reeb_lo : (84530647 : ℝ) / 100000 < m_p / q₀ := by
      rw [lt_div_iff₀ hq_pos]
      nlinarith
    have hL_reeb_hi : m_p / q₀ < (84530650 : ℝ) / 100000 := by
      rw [div_lt_iff₀ hq_pos]
      nlinarith
    have hstat_reeb_lo : -(9639 : ℝ) / 10000 < cottinghamStaticDipole α (m_p / q₀) := by
      unfold cottinghamStaticDipole
      nlinarith
    have hstat_reeb_hi : cottinghamStaticDipole α (m_p / q₀) < -(9638 : ℝ) / 10000 := by
      unfold cottinghamStaticDipole
      nlinarith
    have hstat_843_lo : -(9614 : ℝ) / 10000 < cottinghamStaticDipole α ((84309 : ℝ) / 100) := by
      unfold cottinghamStaticDipole
      linarith
    have hstat_843_hi : cottinghamStaticDipole α ((84309 : ℝ) / 100) < -(9613 : ℝ) / 10000 := by
      unfold cottinghamStaticDipole
      linarith
    exact ⟨hF0, hFderiv, hstat_reeb_lo, hstat_reeb_hi, hstat_843_lo, hstat_843_hi⟩

end QOU.Transcendental.EightfoldWay.CottinghamElasticBornReal
