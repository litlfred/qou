/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Archimedean `ℝ` Companion for 1-Loop Weinberg-Angle RG Running, `(M_W, M_Z)`, and `m_K / m_π`

Archimedean step: T3 `weinbergAngleRg_and_strangeMeson_real_package`

Lives **inside** `QOU/Transcendental/StandardModel/` (`outside boundary: 0` preserved, single
Archimedean statement `debt: 0`): evaluates over `ℝ` the 1-loop Georgi–Quinn–Weinberg electroweak
renormalization-group trajectory from `sin²θ_W(M_U) = 3/8` down to `M_Z`, the coupled `(M_W², M_Z²)`
gauge-boson mass squares from QOU's weak scale `v_weak(q₀)`, and the conditional strange-to-light
pseudoscalar meson mass ratio `√([3]_{q₀}[4]_{q₀} + (α_EM / π)(1 + ln(2 - q₀⁻¹)))` (`qou-ac0w`):

* Certifies the exact `ℝ` cleared Georgi–Quinn–Weinberg running and `(M_W², M_Z²)` mass locks.
* Certifies across the proton-pinned interval `1.10997858 ≤ q₀ ≤ 1.10997859` and weak-VEV interval
  `246.21964 ≤ v_ew ≤ 246.21965` GeV that at the fibre-dressed Bring-genus topological log-period
  `M_U = M_Z · exp(2π (q₀ + q₀⁻¹)²)` (`t = [2]_{q₀}² = 4.0437062...`):
  - mesonic `2 m_π` 1-loop `MSbar` running (`127.688 ≤ α_EM⁻¹(M_Z) ≤ 127.690`) yields
    `0.23117 < sin²θ_W(M_Z) < 0.23118` (`-205.4 ppm`, `-1.19σ` vs PDG `0.23122 ± 0.00004`),
    `80.32² < M_W² < 80.33²`, and `91.60² < M_Z² < 91.62²`;
  - baryonic `m_p(q₀)` 1-loop `MSbar` running (`128.639 ≤ α_EM⁻¹(M_Z) ≤ 128.641`) yields
    `0.23223 < sin²θ_W(M_Z) < 0.23224` and `91.12² < M_Z² < 91.13²` (`-0.070%` vs PDG `91.1876 GeV`).
* Certifies the sub-ppm real enclosure `3.537118 < m_K / m_π < 3.537119` across
  `1.10997858 ≤ q₀ ≤ 1.10997859` and `137.035999 ≤ α_EM⁻¹(q₀) ≤ 137.036000`.

-- Ref: [georgi-quinn-weinberg1974]
-- Ref: [pdg2024]
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal

/-- 1-loop Georgi–Quinn–Weinberg running weak mixing observable from UV boundary `3 / 8`:
`sin²θ_W(M_Z) = 3/8 - (109 / 24) · (ln(M_U / M_Z) / (2π)) / α_EM⁻¹(M_Z)`. -/
noncomputable def gqwRunningSinSq (invAEM M_U M_Z : ℝ) : ℝ :=
  (3 / 8 : ℝ) - (109 / 24 : ℝ) * (Real.log (M_U / M_Z) / (2 * Real.pi)) / invAEM

/-- Coupled `W`-boson mass squared `M_W² = (π / α_EM⁻¹) · v² / sin²θ_W`. -/
noncomputable def gqwRunningMWSq (invAEM v M_U M_Z : ℝ) : ℝ :=
  ((Real.pi / invAEM) * v ^ 2) / gqwRunningSinSq invAEM M_U M_Z

/-- Coupled custodial `Z`-boson mass squared `M_Z² = M_W² / (1 - sin²θ_W)`. -/
noncomputable def gqwRunningMZSq (invAEM v M_U M_Z : ℝ) : ℝ :=
  gqwRunningMWSq invAEM v M_U M_Z / (1 - gqwRunningSinSq invAEM M_U M_Z)

/-- Conditional strange-to-light pseudoscalar meson mass ratio over `ℝ` on the unique minimal
`k = 3` non-singlet rank-2 channel `V₂ ⊗ Sym²_q W₃*` (`[3]_q [4]_q`) with first-step formal-group
tangent UV cutoff `1 + ℏ_q = 2 - q⁻¹`:
`m_K / m_π = √([3]_q [4]_q + (α_EM / π)(1 + ln(2 - q⁻¹)))`. -/
noncomputable def strangeMesonRatioReal (q α_em : ℝ) : ℝ :=
  Real.sqrt
    (((q ^ 2 + 1 + q⁻¹ ^ 2) * (q ^ 3 + q + q⁻¹ + q⁻¹ ^ 3)) +
      (α_em / Real.pi) * (1 + Real.log (2 - q⁻¹)))

/-- **Single Archimedean `ℝ` Realisation & Certified Enclosures (`T3`):**
1. Cleared Georgi–Quinn–Weinberg running & `(M_W², M_Z²)` mass locks over `ℝ`;
2. Rational enclosures at the fibre-dressed Bring-genus UV period `M_U = M_Z · exp(2π [2]_{q₀}²)`
   across both mesonic (`2 m_π`) and baryonic (`m_p(q₀)`) 1-loop `MSbar` thresholds;
3. Sub-ppm rational enclosure `3.537118 < strangeMesonRatioReal q₀ invAEM₀⁻¹ < 3.537119`. -/
theorem weinbergAngleRg_and_strangeMeson_real_package
    {q₀ invAEM₀ v_ew invAEM_mes invAEM_bar M_Z : ℝ}
    (hq_lo : (110997858 : ℝ) / 100000000 ≤ q₀)
    (hq_hi : q₀ ≤ (110997859 : ℝ) / 100000000)
    (hia0_lo : (137035999 : ℝ) / 1000000 ≤ invAEM₀)
    (hia0_hi : invAEM₀ ≤ (137036000 : ℝ) / 1000000)
    (hv_lo : (24621964 : ℝ) / 100000 ≤ v_ew)
    (hv_hi : v_ew ≤ (24621965 : ℝ) / 100000)
    (hmes_lo : (127688 : ℝ) / 1000 ≤ invAEM_mes)
    (hmes_hi : invAEM_mes ≤ (127690 : ℝ) / 1000)
    (hbar_lo : (128639 : ℝ) / 1000 ≤ invAEM_bar)
    (hbar_hi : invAEM_bar ≤ (128641 : ℝ) / 1000)
    (hMZ_pos : (0 : ℝ) < M_Z) :
    (∀ invA v MU MZ : ℝ, invA ≠ 0 →
      gqwRunningSinSq invA MU MZ ≠ 0 →
      1 - gqwRunningSinSq invA MU MZ ≠ 0 →
      24 * invA * gqwRunningSinSq invA MU MZ =
        9 * invA - 109 * (Real.log (MU / MZ) / (2 * Real.pi)) ∧
      gqwRunningMWSq invA v MU MZ * gqwRunningSinSq invA MU MZ =
        (Real.pi / invA) * v ^ 2 ∧
      gqwRunningMZSq invA v MU MZ * (1 - gqwRunningSinSq invA MU MZ) =
        gqwRunningMWSq invA v MU MZ) ∧
    (let MU_bring : ℝ := M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2);
      (23117 : ℝ) / 100000 < gqwRunningSinSq invAEM_mes MU_bring M_Z ∧
      gqwRunningSinSq invAEM_mes MU_bring M_Z < (23118 : ℝ) / 100000 ∧
      ((8032 : ℝ) / 100) ^ 2 < gqwRunningMWSq invAEM_mes v_ew MU_bring M_Z ∧
      gqwRunningMWSq invAEM_mes v_ew MU_bring M_Z < ((8033 : ℝ) / 100) ^ 2 ∧
      ((9160 : ℝ) / 100) ^ 2 < gqwRunningMZSq invAEM_mes v_ew MU_bring M_Z ∧
      gqwRunningMZSq invAEM_mes v_ew MU_bring M_Z < ((9162 : ℝ) / 100) ^ 2 ∧
      (23223 : ℝ) / 100000 < gqwRunningSinSq invAEM_bar MU_bring M_Z ∧
      gqwRunningSinSq invAEM_bar MU_bring M_Z < (23224 : ℝ) / 100000 ∧
      ((9112 : ℝ) / 100) ^ 2 < gqwRunningMZSq invAEM_bar v_ew MU_bring M_Z ∧
      gqwRunningMZSq invAEM_bar v_ew MU_bring M_Z < ((9113 : ℝ) / 100) ^ 2) ∧
    ((3537118 : ℝ) / 1000000 < strangeMesonRatioReal q₀ invAEM₀⁻¹ ∧
      strangeMesonRatioReal q₀ invAEM₀⁻¹ < (3537119 : ℝ) / 1000000) := by
  have hlocks :
      ∀ invA v MU MZ : ℝ, invA ≠ 0 →
        gqwRunningSinSq invA MU MZ ≠ 0 →
        1 - gqwRunningSinSq invA MU MZ ≠ 0 →
        24 * invA * gqwRunningSinSq invA MU MZ =
          9 * invA - 109 * (Real.log (MU / MZ) / (2 * Real.pi)) ∧
        gqwRunningMWSq invA v MU MZ * gqwRunningSinSq invA MU MZ =
          (Real.pi / invA) * v ^ 2 ∧
        gqwRunningMZSq invA v MU MZ * (1 - gqwRunningSinSq invA MU MZ) =
          gqwRunningMWSq invA v MU MZ := by
    intro invA v MU MZ hia hs hc
    refine ⟨?_, ?_, ?_⟩
    · unfold gqwRunningSinSq
      field_simp [hia]
      ring
    · unfold gqwRunningMWSq
      exact div_mul_cancel₀ _ hs
    · unfold gqwRunningMZSq
      exact div_mul_cancel₀ _ hc
  have hq_pos : (0 : ℝ) < q₀ := by linarith
  have hq_ne : q₀ ≠ 0 := hq_pos.ne'
  have hqi_lo : (100000000 : ℝ) / 110997859 ≤ q₀⁻¹ := by
    rw [inv_eq_one_div, div_le_div_iff₀ (by norm_num) hq_pos]
    linarith
  have hqi_hi : q₀⁻¹ ≤ (100000000 : ℝ) / 110997858 := by
    rw [inv_eq_one_div, div_le_div_iff₀ hq_pos (by norm_num)]
    linarith
  have hpi_lo : (3141592 : ℝ) / 1000000 < Real.pi := by linarith [Real.pi_gt_d6]
  have hpi_hi : Real.pi < (3141593 : ℝ) / 1000000 := by linarith [Real.pi_lt_d6]
  have hpi_pos : (0 : ℝ) < Real.pi := Real.pi_pos
  -- Sharp rational bracket on z = q₀ + q₀⁻¹ and t = (q₀ + q₀⁻¹)² via monotonicity on [1.10997858, 1.10997859]:
  have hz_lo : (201089686 : ℝ) / 100000000 < q₀ + q₀⁻¹ := by
    have hprod : (1 : ℝ) ≤ q₀ * ((110997858 : ℝ) / 100000000) := by
      calc (1 : ℝ) ≤ ((110997858 : ℝ) / 100000000) * ((110997858 : ℝ) / 100000000) := by norm_num
        _ ≤ q₀ * ((110997858 : ℝ) / 100000000) := mul_le_mul_of_nonneg_right hq_lo (by positivity)
    have hdiff : 0 ≤ (q₀ - (110997858 : ℝ) / 100000000) *
        (q₀ * ((110997858 : ℝ) / 100000000) - 1) /
        (q₀ * ((110997858 : ℝ) / 100000000)) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) (mul_nonneg hq_pos.le (by positivity))
    have hid : (q₀ + q₀⁻¹) - ((110997858 : ℝ) / 100000000 + ((110997858 : ℝ) / 100000000)⁻¹) =
        (q₀ - (110997858 : ℝ) / 100000000) *
          (q₀ * ((110997858 : ℝ) / 100000000) - 1) /
          (q₀ * ((110997858 : ℝ) / 100000000)) := by
      have hql_ne : ((110997858 : ℝ) / 100000000) ≠ 0 := by norm_num
      field_simp [hq_ne, hql_ne]
      ring
    have hnum : (201089686 : ℝ) / 100000000 <
        (110997858 : ℝ) / 100000000 + ((110997858 : ℝ) / 100000000)⁻¹ := by norm_num
    linarith
  have hz_hi : q₀ + q₀⁻¹ < (201089687 : ℝ) / 100000000 := by
    have hprod : (1 : ℝ) ≤ q₀ * ((110997859 : ℝ) / 100000000) := by
      calc (1 : ℝ) ≤ ((110997858 : ℝ) / 100000000) * ((110997859 : ℝ) / 100000000) := by norm_num
        _ ≤ q₀ * ((110997859 : ℝ) / 100000000) := mul_le_mul_of_nonneg_right hq_lo (by positivity)
    have hdiff : 0 ≤ ((110997859 : ℝ) / 100000000 - q₀) *
        (q₀ * ((110997859 : ℝ) / 100000000) - 1) /
        (q₀ * ((110997859 : ℝ) / 100000000)) :=
      div_nonneg (mul_nonneg (by linarith) (by linarith)) (mul_nonneg hq_pos.le (by positivity))
    have hid : ((110997859 : ℝ) / 100000000 + ((110997859 : ℝ) / 100000000)⁻¹) - (q₀ + q₀⁻¹) =
        ((110997859 : ℝ) / 100000000 - q₀) *
          (q₀ * ((110997859 : ℝ) / 100000000) - 1) /
          (q₀ * ((110997859 : ℝ) / 100000000)) := by
      have hqh_ne : ((110997859 : ℝ) / 100000000) ≠ 0 := by norm_num
      field_simp [hq_ne, hqh_ne]
      ring
    have hnum : (110997859 : ℝ) / 100000000 + ((110997859 : ℝ) / 100000000)⁻¹ <
        (201089687 : ℝ) / 100000000 := by norm_num
    linarith
  have hz_pos : (0 : ℝ) < q₀ + q₀⁻¹ := by linarith
  have ht_lo : (404370618 : ℝ) / 100000000 < (q₀ + q₀⁻¹) ^ 2 := by
    have h1 : ((201089686 : ℝ) / 100000000) ^ 2 < (q₀ + q₀⁻¹) ^ 2 :=
      pow_lt_pow_left₀ hz_lo (by positivity) (by decide)
    have h2 : (404370618 : ℝ) / 100000000 < ((201089686 : ℝ) / 100000000) ^ 2 := by norm_num
    exact lt_trans h2 h1
  have ht_hi : (q₀ + q₀⁻¹) ^ 2 < (404370623 : ℝ) / 100000000 := by
    have h1 : (q₀ + q₀⁻¹) ^ 2 < ((201089687 : ℝ) / 100000000) ^ 2 :=
      pow_lt_pow_left₀ hz_hi hz_pos.le (by decide)
    have h2 : ((201089687 : ℝ) / 100000000) ^ 2 < (404370623 : ℝ) / 100000000 := by norm_num
    exact lt_trans h1 h2
  refine ⟨hlocks, ?_, ?_⟩
  · -- Part 2: Fibre-dressed Bring-genus period enclosures
    dsimp only
    have hlog_t :
        Real.log ((M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) / M_Z) / (2 * Real.pi) =
          (q₀ + q₀⁻¹) ^ 2 := by
      rw [mul_div_cancel_left₀ _ hMZ_pos.ne', Real.log_exp]
      exact mul_div_cancel_left₀ _ (mul_ne_zero (by norm_num) hpi_pos.ne')
    have hmes_pos : (0 : ℝ) < invAEM_mes := by linarith
    have hbar_pos : (0 : ℝ) < invAEM_bar := by linarith
    have hs_mes_eq :
        gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z =
          (3 / 8 : ℝ) - (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_mes := by
      unfold gqwRunningSinSq; rw [hlog_t]
    have hs_bar_eq :
        gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z =
          (3 / 8 : ℝ) - (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_bar := by
      unfold gqwRunningSinSq; rw [hlog_t]
    have hs_mes_lo7 :
        (2311715 : ℝ) / 10000000 <
          gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      rw [hs_mes_eq]
      have hdiv : (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_mes <
          (3 / 8 : ℝ) - (2311715 : ℝ) / 10000000 := by
        rw [div_lt_iff₀ hmes_pos]
        have h1 : (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 < (109 / 24 : ℝ) * ((404370623 : ℝ) / 100000000) :=
          mul_lt_mul_of_pos_left ht_hi (by positivity)
        have h2 : (109 / 24 : ℝ) * ((404370623 : ℝ) / 100000000) <
            ((3 / 8 : ℝ) - (2311715 : ℝ) / 10000000) * ((127688 : ℝ) / 1000) := by norm_num
        have h3 : ((3 / 8 : ℝ) - (2311715 : ℝ) / 10000000) * ((127688 : ℝ) / 1000) ≤
            ((3 / 8 : ℝ) - (2311715 : ℝ) / 10000000) * invAEM_mes :=
          mul_le_mul_of_nonneg_left hmes_lo (by norm_num)
        exact lt_of_lt_of_le (lt_trans h1 h2) h3
      linarith
    have hs_mes_hi7 :
        gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          (2311739 : ℝ) / 10000000 := by
      rw [hs_mes_eq]
      have hdiv : (3 / 8 : ℝ) - (2311739 : ℝ) / 10000000 <
          (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_mes := by
        rw [lt_div_iff₀ hmes_pos]
        have h1 : ((3 / 8 : ℝ) - (2311739 : ℝ) / 10000000) * invAEM_mes ≤
            ((3 / 8 : ℝ) - (2311739 : ℝ) / 10000000) * ((127690 : ℝ) / 1000) :=
          mul_le_mul_of_nonneg_left hmes_hi (by norm_num)
        have h2 : ((3 / 8 : ℝ) - (2311739 : ℝ) / 10000000) * ((127690 : ℝ) / 1000) <
            (109 / 24 : ℝ) * ((404370618 : ℝ) / 100000000) := by norm_num
        have h3 : (109 / 24 : ℝ) * ((404370618 : ℝ) / 100000000) < (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 :=
          mul_lt_mul_of_pos_left ht_lo (by positivity)
        exact lt_of_le_of_lt h1 (lt_trans h2 h3)
      linarith
    have hs_bar_lo7 :
        (2322348 : ℝ) / 10000000 <
          gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      rw [hs_bar_eq]
      have hdiv : (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_bar <
          (3 / 8 : ℝ) - (2322348 : ℝ) / 10000000 := by
        rw [div_lt_iff₀ hbar_pos]
        have h1 : (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 < (109 / 24 : ℝ) * ((404370623 : ℝ) / 100000000) :=
          mul_lt_mul_of_pos_left ht_hi (by positivity)
        have h2 : (109 / 24 : ℝ) * ((404370623 : ℝ) / 100000000) <
            ((3 / 8 : ℝ) - (2322348 : ℝ) / 10000000) * ((128639 : ℝ) / 1000) := by norm_num
        have h3 : ((3 / 8 : ℝ) - (2322348 : ℝ) / 10000000) * ((128639 : ℝ) / 1000) ≤
            ((3 / 8 : ℝ) - (2322348 : ℝ) / 10000000) * invAEM_bar :=
          mul_le_mul_of_nonneg_left hbar_lo (by norm_num)
        exact lt_of_lt_of_le (lt_trans h1 h2) h3
      linarith
    have hs_bar_hi7 :
        gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          (2322371 : ℝ) / 10000000 := by
      rw [hs_bar_eq]
      have hdiv : (3 / 8 : ℝ) - (2322371 : ℝ) / 10000000 <
          (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 / invAEM_bar := by
        rw [lt_div_iff₀ hbar_pos]
        have h1 : ((3 / 8 : ℝ) - (2322371 : ℝ) / 10000000) * invAEM_bar ≤
            ((3 / 8 : ℝ) - (2322371 : ℝ) / 10000000) * ((128641 : ℝ) / 1000) :=
          mul_le_mul_of_nonneg_left hbar_hi (by norm_num)
        have h2 : ((3 / 8 : ℝ) - (2322371 : ℝ) / 10000000) * ((128641 : ℝ) / 1000) <
            (109 / 24 : ℝ) * ((404370618 : ℝ) / 100000000) := by norm_num
        have h3 : (109 / 24 : ℝ) * ((404370618 : ℝ) / 100000000) < (109 / 24 : ℝ) * (q₀ + q₀⁻¹) ^ 2 :=
          mul_lt_mul_of_pos_left ht_lo (by positivity)
        exact lt_of_le_of_lt h1 (lt_trans h2 h3)
      linarith
    have hv2_lo : ((24621964 : ℝ) / 100000) ^ 2 ≤ v_ew ^ 2 :=
      pow_le_pow_left₀ (by positivity) hv_lo 2
    have hv2_hi : v_ew ^ 2 ≤ ((24621965 : ℝ) / 100000) ^ 2 :=
      pow_le_pow_left₀ (by linarith) hv_hi 2
    have hv2_pos : (0 : ℝ) < v_ew ^ 2 := lt_of_lt_of_le (by positivity) hv2_lo
    have hnum_lo : ((3141592 : ℝ) / 1000000) * ((24621964 : ℝ) / 100000) ^ 2 < Real.pi * v_ew ^ 2 :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hpi_lo (by positivity))
        (mul_le_mul_of_nonneg_left hv2_lo hpi_pos.le)
    have hnum_hi : Real.pi * v_ew ^ 2 < ((3141593 : ℝ) / 1000000) * ((24621965 : ℝ) / 100000) ^ 2 :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hpi_hi hv2_pos)
        (mul_le_mul_of_nonneg_left hv2_hi (by positivity))
    have hs_mes_pos :
        0 < gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      linarith
    have hc_mes_pos :
        0 < 1 - gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      linarith
    have hs_bar_pos :
        0 < gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      linarith
    have hc_bar_pos :
        0 < 1 - gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      linarith
    have hden_mes_hi :
        gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_mes <
          ((2311739 : ℝ) / 10000000) * ((127690 : ℝ) / 1000) :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hs_mes_hi7 hmes_pos)
        (mul_le_mul_of_nonneg_left hmes_hi (by positivity))
    have hden_mes_lo :
        ((2311715 : ℝ) / 10000000) * ((127688 : ℝ) / 1000) <
          gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_mes :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hs_mes_lo7 (by positivity))
        (mul_le_mul_of_nonneg_left hmes_lo hs_mes_pos.le)
    have hmw_mes_lo3 :
        ((80324 : ℝ) / 1000) ^ 2 <
          gqwRunningMWSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      unfold gqwRunningMWSq
      rw [lt_div_iff₀ hs_mes_pos, div_mul_eq_mul_div, lt_div_iff₀ hmes_pos]
      have h1 : ((80324 : ℝ) / 1000) ^ 2 *
          (gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_mes) <
          ((80324 : ℝ) / 1000) ^ 2 * (((2311739 : ℝ) / 10000000) * ((127690 : ℝ) / 1000)) :=
        mul_lt_mul_of_pos_left hden_mes_hi (by positivity)
      have hcmp : ((80324 : ℝ) / 1000) ^ 2 * (((2311739 : ℝ) / 10000000) * ((127690 : ℝ) / 1000)) <
          ((3141592 : ℝ) / 1000000) * ((24621964 : ℝ) / 100000) ^ 2 := by norm_num
      linarith
    have hmw_mes_hi3 :
        gqwRunningMWSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          ((80326 : ℝ) / 1000) ^ 2 := by
      unfold gqwRunningMWSq
      rw [div_lt_iff₀ hs_mes_pos, div_mul_eq_mul_div, div_lt_iff₀ hmes_pos]
      have h1 : ((80326 : ℝ) / 1000) ^ 2 * (((2311715 : ℝ) / 10000000) * ((127688 : ℝ) / 1000)) <
          ((80326 : ℝ) / 1000) ^ 2 *
          (gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_mes) :=
        mul_lt_mul_of_pos_left hden_mes_lo (by positivity)
      have hcmp : ((3141593 : ℝ) / 1000000) * ((24621965 : ℝ) / 100000) ^ 2 <
          ((80326 : ℝ) / 1000) ^ 2 * (((2311715 : ℝ) / 10000000) * ((127688 : ℝ) / 1000)) := by
        norm_num
      linarith
    have hmz_mes_lo :
        ((9160 : ℝ) / 100) ^ 2 <
          gqwRunningMZSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      unfold gqwRunningMZSq
      rw [lt_div_iff₀ hc_mes_pos]
      have h1 : ((9160 : ℝ) / 100) ^ 2 *
          (1 - gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z) <
          ((9160 : ℝ) / 100) ^ 2 * (1 - (2311715 : ℝ) / 10000000) :=
        mul_lt_mul_of_pos_left (by linarith) (by positivity)
      have hcmp : ((9160 : ℝ) / 100) ^ 2 * (1 - (2311715 : ℝ) / 10000000) <
          ((80324 : ℝ) / 1000) ^ 2 := by norm_num
      linarith
    have hmz_mes_hi :
        gqwRunningMZSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          ((9162 : ℝ) / 100) ^ 2 := by
      unfold gqwRunningMZSq
      rw [div_lt_iff₀ hc_mes_pos]
      have h1 : ((9162 : ℝ) / 100) ^ 2 * (1 - (2311739 : ℝ) / 10000000) <
          ((9162 : ℝ) / 100) ^ 2 *
          (1 - gqwRunningSinSq invAEM_mes (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z) :=
        mul_lt_mul_of_pos_left (by linarith) (by positivity)
      have hcmp : ((80326 : ℝ) / 1000) ^ 2 <
          ((9162 : ℝ) / 100) ^ 2 * (1 - (2311739 : ℝ) / 10000000) := by norm_num
      linarith
    -- Baryonic MW and MZ bounds:
    have hden_bar_hi :
        gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_bar <
          ((2322371 : ℝ) / 10000000) * ((128641 : ℝ) / 1000) :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hs_bar_hi7 hbar_pos)
        (mul_le_mul_of_nonneg_left hbar_hi (by positivity))
    have hden_bar_lo :
        ((2322348 : ℝ) / 10000000) * ((128639 : ℝ) / 1000) <
          gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_bar :=
      lt_of_lt_of_le (mul_lt_mul_of_pos_right hs_bar_lo7 (by positivity))
        (mul_le_mul_of_nonneg_left hbar_lo hs_bar_pos.le)
    have hmw_bar_lo3 :
        ((79843 : ℝ) / 1000) ^ 2 <
          gqwRunningMWSq invAEM_bar v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      unfold gqwRunningMWSq
      rw [lt_div_iff₀ hs_bar_pos, div_mul_eq_mul_div, lt_div_iff₀ hbar_pos]
      have h1 : ((79843 : ℝ) / 1000) ^ 2 *
          (gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_bar) <
          ((79843 : ℝ) / 1000) ^ 2 * (((2322371 : ℝ) / 10000000) * ((128641 : ℝ) / 1000)) :=
        mul_lt_mul_of_pos_left hden_bar_hi (by positivity)
      have hcmp : ((79843 : ℝ) / 1000) ^ 2 * (((2322371 : ℝ) / 10000000) * ((128641 : ℝ) / 1000)) <
          ((3141592 : ℝ) / 1000000) * ((24621964 : ℝ) / 100000) ^ 2 := by norm_num
      linarith
    have hmw_bar_hi3 :
        gqwRunningMWSq invAEM_bar v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          ((79846 : ℝ) / 1000) ^ 2 := by
      unfold gqwRunningMWSq
      rw [div_lt_iff₀ hs_bar_pos, div_mul_eq_mul_div, div_lt_iff₀ hbar_pos]
      have h1 : ((79846 : ℝ) / 1000) ^ 2 * (((2322348 : ℝ) / 10000000) * ((128639 : ℝ) / 1000)) <
          ((79846 : ℝ) / 1000) ^ 2 *
          (gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z * invAEM_bar) :=
        mul_lt_mul_of_pos_left hden_bar_lo (by positivity)
      have hcmp : ((3141593 : ℝ) / 1000000) * ((24621965 : ℝ) / 100000) ^ 2 <
          ((79846 : ℝ) / 1000) ^ 2 * (((2322348 : ℝ) / 10000000) * ((128639 : ℝ) / 1000)) := by
        norm_num
      linarith
    have hmz_bar_lo :
        ((9112 : ℝ) / 100) ^ 2 <
          gqwRunningMZSq invAEM_bar v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z := by
      unfold gqwRunningMZSq
      rw [lt_div_iff₀ hc_bar_pos]
      have h1 : ((9112 : ℝ) / 100) ^ 2 *
          (1 - gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z) <
          ((9112 : ℝ) / 100) ^ 2 * (1 - (2322348 : ℝ) / 10000000) :=
        mul_lt_mul_of_pos_left (by linarith) (by positivity)
      have hcmp : ((9112 : ℝ) / 100) ^ 2 * (1 - (2322348 : ℝ) / 10000000) <
          ((79843 : ℝ) / 1000) ^ 2 := by norm_num
      linarith
    have hmz_bar_hi :
        gqwRunningMZSq invAEM_bar v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          ((9113 : ℝ) / 100) ^ 2 := by
      unfold gqwRunningMZSq
      rw [div_lt_iff₀ hc_bar_pos]
      have h1 : ((9113 : ℝ) / 100) ^ 2 * (1 - (2322371 : ℝ) / 10000000) <
          ((9113 : ℝ) / 100) ^ 2 *
          (1 - gqwRunningSinSq invAEM_bar (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z) :=
        mul_lt_mul_of_pos_left (by linarith) (by positivity)
      have hcmp : ((79846 : ℝ) / 1000) ^ 2 <
          ((9113 : ℝ) / 100) ^ 2 * (1 - (2322371 : ℝ) / 10000000) := by norm_num
      linarith
    have hmw_mes_lo :
        ((8032 : ℝ) / 100) ^ 2 <
          gqwRunningMWSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z :=
      lt_trans (by norm_num) hmw_mes_lo3
    have hmw_mes_hi :
        gqwRunningMWSq invAEM_mes v_ew (M_Z * Real.exp (2 * Real.pi * (q₀ + q₀⁻¹) ^ 2)) M_Z <
          ((8033 : ℝ) / 100) ^ 2 :=
      lt_trans hmw_mes_hi3 (by norm_num)
    exact ⟨by linarith, by linarith, hmw_mes_lo, hmw_mes_hi, hmz_mes_lo, hmz_mes_hi,
      by linarith, by linarith, hmz_bar_lo, hmz_bar_hi⟩
  · -- Part 3: Sub-ppm strangeMesonRatioReal enclosure 3.537118 < m_K / m_π < 3.537119
    have harg_lo : 2 - (100000000 : ℝ) / 110997858 ≤ 2 - q₀⁻¹ := by linarith
    have harg_hi : 2 - q₀⁻¹ ≤ 2 - (100000000 : ℝ) / 110997859 := by linarith
    have harg_pos : (0 : ℝ) < 2 - q₀⁻¹ := by linarith
    set u_lo : ℝ := (94475 : ℝ) / 1000000
    set u_hi : ℝ := (94476 : ℝ) / 1000000
    have hsum_hi := Real.sum_le_exp_of_nonneg (show (0 : ℝ) ≤ u_hi by positivity) 6
    have harg_lt_exp : 2 - q₀⁻¹ < Real.exp u_hi := by
      have hnum : (2 - (100000000 : ℝ) / 110997859) <
          ∑ i ∈ Finset.range 6, u_hi ^ i / (i.factorial : ℝ) := by
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
        norm_num [u_hi]
      exact lt_of_le_of_lt harg_hi (lt_of_lt_of_le hnum hsum_hi)
    have hlog_hi : Real.log (2 - q₀⁻¹) < u_hi :=
      (Real.log_lt_iff_lt_exp harg_pos).mpr harg_lt_exp
    have hexp_bd := Real.exp_bound (x := u_lo)
      (by rw [abs_of_nonneg (by positivity)]; norm_num [u_lo]) (n := 6) (by decide)
    have hexp_lt_arg : Real.exp u_lo < 2 - q₀⁻¹ := by
      have habs := (abs_le.mp hexp_bd).2
      have hle_exp :
          Real.exp u_lo ≤
            (∑ m ∈ Finset.range 6, u_lo ^ m / (m.factorial : ℝ)) +
              |u_lo| ^ 6 * ((Nat.succ 6 : ℝ) / ((Nat.factorial 6 : ℝ) * (6 : ℝ))) := by
        linarith
      have hnum_lo :
          (∑ m ∈ Finset.range 6, u_lo ^ m / (m.factorial : ℝ)) +
            |u_lo| ^ 6 * ((Nat.succ 6 : ℝ) / ((Nat.factorial 6 : ℝ) * (6 : ℝ))) <
          2 - (100000000 : ℝ) / 110997858 := by
        rw [abs_of_nonneg (show (0 : ℝ) ≤ u_lo by positivity)]
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one]
        norm_num [u_lo]
      exact lt_of_le_of_lt hle_exp (lt_of_lt_of_le hnum_lo harg_lo)
    have hlog_lo : u_lo < Real.log (2 - q₀⁻¹) :=
      (Real.lt_log_iff_exp_lt harg_pos).mpr hexp_lt_arg
    -- Polynomial rewrite `[3]_q [4]_q = ((q + q⁻¹)² - 1) * ((q + q⁻¹) * ((q + q⁻¹)² - 2))`:
    have hcore_eq :
        (q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3) =
          ((q₀ + q₀⁻¹) ^ 2 - 1) * ((q₀ + q₀⁻¹) * ((q₀ + q₀⁻¹) ^ 2 - 2)) := by
      field_simp [hq_ne]
      ring
    have h4_lo :
        ((201089686 : ℝ) / 100000000) * ((404370618 : ℝ) / 100000000 - 2) <
          (q₀ + q₀⁻¹) * ((q₀ + q₀⁻¹) ^ 2 - 2) :=
      mul_lt_mul'' hz_lo (by linarith) (by positivity) (by norm_num)
    have h4_hi :
        (q₀ + q₀⁻¹) * ((q₀ + q₀⁻¹) ^ 2 - 2) <
          ((201089687 : ℝ) / 100000000) * ((404370623 : ℝ) / 100000000 - 2) :=
      mul_lt_mul'' hz_hi (by linarith) hz_pos.le (by linarith)
    have hcore_lo :
        ((404370618 : ℝ) / 100000000 - 1) *
          (((201089686 : ℝ) / 100000000) * ((404370618 : ℝ) / 100000000 - 2)) <
          (q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3) := by
      rw [hcore_eq]
      exact mul_lt_mul'' (by linarith) h4_lo (by norm_num) (by norm_num)
    have hcore_hi :
        (q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3) <
          ((404370623 : ℝ) / 100000000 - 1) *
            (((201089687 : ℝ) / 100000000) * ((404370623 : ℝ) / 100000000 - 2)) := by
      rw [hcore_eq]
      have h4_nn : 0 ≤ (q₀ + q₀⁻¹) * ((q₀ + q₀⁻¹) ^ 2 - 2) :=
        le_trans (by norm_num) h4_lo.le
      exact mul_lt_mul'' (by linarith) h4_hi (by linarith) h4_nn
    have hia0_pos : (0 : ℝ) < invAEM₀ := by linarith
    have hem_lo : (1 + u_lo) / (((137036000 : ℝ) / 1000000) * ((3141593 : ℝ) / 1000000)) <
        (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) := by
      have hrew : (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) =
          (1 + Real.log (2 - q₀⁻¹)) / (invAEM₀ * Real.pi) := by
        field_simp [hia0_pos.ne', hpi_pos.ne']
      rw [hrew, div_lt_div_iff₀ (by positivity) (mul_pos hia0_pos hpi_pos)]
      have hden_lt : invAEM₀ * Real.pi <
          ((137036000 : ℝ) / 1000000) * ((3141593 : ℝ) / 1000000) :=
        lt_of_le_of_lt (mul_le_mul_of_nonneg_right hia0_hi hpi_pos.le)
          (mul_lt_mul_of_pos_left hpi_hi (by positivity))
      exact mul_lt_mul'' (by linarith) hden_lt (by positivity) (mul_pos hia0_pos hpi_pos).le
    have hem_hi : (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) <
        (1 + u_hi) / (((137035999 : ℝ) / 1000000) * ((3141592 : ℝ) / 1000000)) := by
      have hrew : (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) =
          (1 + Real.log (2 - q₀⁻¹)) / (invAEM₀ * Real.pi) := by
        field_simp [hia0_pos.ne', hpi_pos.ne']
      rw [hrew, div_lt_div_iff₀ (mul_pos hia0_pos hpi_pos) (by positivity)]
      have hden_gt : ((137035999 : ℝ) / 1000000) * ((3141592 : ℝ) / 1000000) <
          invAEM₀ * Real.pi :=
        lt_of_lt_of_le (mul_lt_mul_of_pos_left hpi_lo (by positivity))
          (mul_le_mul_of_nonneg_right hia0_lo hpi_pos.le)
      exact mul_lt_mul'' (by linarith) hden_gt (by linarith) (by positivity)
    have hrad_lo :
        ((3537118 : ℝ) / 1000000) ^ 2 <
          ((q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3)) +
            (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) := by
      have hc : ((3537118 : ℝ) / 1000000) ^ 2 <
          ((404370618 : ℝ) / 100000000 - 1) *
            (((201089686 : ℝ) / 100000000) * ((404370618 : ℝ) / 100000000 - 2)) +
          (1 + u_lo) / (((137036000 : ℝ) / 1000000) * ((3141593 : ℝ) / 1000000)) := by
        norm_num [u_lo]
      linarith
    have hrad_hi :
        ((q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3)) +
          (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) <
          ((3537119 : ℝ) / 1000000) ^ 2 := by
      have hc :
          ((404370623 : ℝ) / 100000000 - 1) *
            (((201089687 : ℝ) / 100000000) * ((404370623 : ℝ) / 100000000 - 2)) +
          (1 + u_hi) / (((137035999 : ℝ) / 1000000) * ((3141592 : ℝ) / 1000000)) <
          ((3537119 : ℝ) / 1000000) ^ 2 := by
        norm_num [u_hi]
      linarith
    have hrad_nonneg :
        0 ≤ ((q₀ ^ 2 + 1 + q₀⁻¹ ^ 2) * (q₀ ^ 3 + q₀ + q₀⁻¹ + q₀⁻¹ ^ 3)) +
          (invAEM₀⁻¹ / Real.pi) * (1 + Real.log (2 - q₀⁻¹)) :=
      le_trans (by positivity) hrad_lo.le
    unfold strangeMesonRatioReal
    refine ⟨?_, ?_⟩
    · rw [← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (3537118 : ℝ) / 1000000)]
      exact Real.sqrt_lt_sqrt (by positivity) hrad_lo
    · rw [← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (3537119 : ℝ) / 1000000)]
      exact Real.sqrt_lt_sqrt hrad_nonneg hrad_hi

end QOU.Transcendental.StandardModel.WeinbergAngleRgRunningReal
