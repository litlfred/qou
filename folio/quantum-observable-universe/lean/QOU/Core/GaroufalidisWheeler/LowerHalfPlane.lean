/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QCalculus.GaroufalidisWheelerCocycleEntries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: the action on the lower half plane, and Euclid's algorithm

`SL(2, ℤ)` acts on the lower half plane with nonzero automorphy factor. `euclid_nat`: a property of
matrices that holds for the translations and passes from `γ` to `γ S T^k` holds for every matrix with lower
left entry `c ≥ 0`; the hypotheses of the step keep the arguments in the cut plane.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/
set_option linter.unusedSectionVars false
open Complex

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT entries_det)
open scoped MatrixGroups

theorem half_cone {τ : ℂ} (h : τ.im ≠ 0) : ¬ LatCone τ (-((1 + τ) / 2)) := fun ⟨m, n, hk⟩ => by
  have h1 := congrArg im hk
  simp at h1
  have h2 : (n : ℝ) = -1 / 2 := mul_right_cancel₀ h (by linarith)
  have : (0 : ℝ) ≤ n := n.cast_nonneg
  linarith

theorem neg_S (τ : ℂ) : -(-1 / τ) = τ⁻¹ := by rw [neg_div, neg_neg, one_div]

theorem im_S_neg {τ : ℂ} (h : τ.im < 0) : (-1 / τ).im < 0 := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at h
  rw [neg_div, one_div, neg_im, inv_im, neg_div, neg_neg]; exact div_neg_of_neg_of_pos h (normSq_pos.2 h0)

theorem jfac_conj (γ : SL(2, ℤ)) (τ : ℂ) : jfac γ ((starRingEnd ℂ) τ) = (starRingEnd ℂ) (jfac γ τ) := by simp [jfac]

theorem jfac_ne_low (γ : SL(2, ℤ)) {τ : ℂ} (h : τ.im < 0) : jfac γ τ ≠ 0 := fun h0 =>
  jfac_ne γ (τ := (starRingEnd ℂ) τ) (by rw [conj_im]; linarith) (by rw [jfac_conj, h0, map_zero])

theorem actT_im_low (γ : SL(2, ℤ)) {τ : ℂ} (h : τ.im < 0) : (actT γ τ).im < 0 := by
  have h1 := actT_im γ (τ := (starRingEnd ℂ) τ) (by rw [conj_im]; linarith)
  have h2 : actT γ ((starRingEnd ℂ) τ) = (starRingEnd ℂ) (actT γ τ) := by simp [actT, jfac, nfac]
  rw [h2, conj_im] at h1; linarith

/-- **Euclid's algorithm on the lower left entry**, with the conditions that keep the arguments in the cut plane. -/
theorem euclid_nat {P : SL(2, ℤ) → Prop} (one : ∀ γ : SL(2, ℤ), γ 1 0 = 0 → γ 1 1 = 1 → P γ)
    (step : ∀ (γ : SL(2, ℤ)) (k : ℤ), (∀ τ : ℂ, jfac (γ * invShift k) τ ∈ slitPlane → τ + k ∈ slitPlane ∧ jfac γ (-1 / (τ + k)) ∈ slitPlane) → P γ → P (γ * invShift k))
    (N : ℕ) : ∀ γ : SL(2, ℤ), γ 1 0 = N → (N = 0 → γ 1 1 = 1) → P γ := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro γ hc hd
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · exact one γ (by simpa using hc) (hd rfl)
    have hN' : (0 : ℤ) < N := by exact_mod_cast hN
    set k : ℤ := -((-(γ 1 1)) / N) with hk
    set m : ℤ := (-(γ 1 1)) % N with hm
    have e1 : N * k - γ 1 1 = m := by have := Int.emod_add_mul_ediv (-(γ 1 1)) N; rw [hk, hm]; linarith
    have m0 : 0 ≤ m := Int.emod_nonneg _ hN'.ne'
    have m1 : m < N := Int.emod_lt_of_pos _ hN'
    have det := entries_det γ
    set γ' : SL(2, ℤ) := γ * (invShift k)⁻¹
    have hg : γ' * invShift k = γ := inv_mul_cancel_right _ _
    obtain ⟨k1, k2, k3, k4⟩ := invShift_entries k
    have q0 := mul_entries γ' (invShift k) 1 0
    have q1 := mul_entries γ' (invShift k) 1 1
    rw [hg, k1, k3] at q0
    rw [hg, k2, k4] at q1
    have g11 : γ' 1 1 = N := by rw [← hc]; linarith
    have g10 : γ' 1 0 = m := by rw [g11] at q1; linarith
    have hF := ih m.toNat (by omega) γ' (by rw [g10]; omega) (fun h => by
      have h0 : m = 0 := by omega
      have h1 := entries_det γ'
      rw [g10, g11, h0, mul_zero, sub_zero] at h1
      rw [g11]
      exact Int.eq_one_of_mul_eq_one_left hN'.le h1)
    have hstep := step γ' k (fun τ hτ => by
      rw [hg] at hτ
      have j1 : jfac γ τ = N * (τ + k) - m := by
        have : (γ 1 1 : ℂ) = N * k - m := by rw [← e1]; push_cast; ring
        simp only [jfac]; rw [hc, this]; push_cast; ring
      have hNr : (0 : ℝ) < N := by exact_mod_cast hN
      have hmr : (0 : ℝ) ≤ m := by exact_mod_cast m0
      have a1 : τ + k ∈ slitPlane := by
        rw [← slit_mul hNr]
        have := slit_add hτ hmr
        rwa [j1, show (N * (τ + k) - m + ((m : ℝ) : ℂ) : ℂ) = ((N : ℝ) : ℂ) * (τ + k) by push_cast; ring] at this
      refine ⟨a1, ?_⟩
      have h0 := slitPlane_ne_zero a1
      have j2 : jfac γ' (-1 / (τ + k)) = N + ((m : ℝ) : ℂ) * (-1 / (τ + k)) := by
        simp only [jfac]; rw [g10, g11]; push_cast; ring
      rw [j2]
      rcases hmr.eq_or_lt with h2 | h2
      · rw [← h2]; left; simpa using hN
      by_cases hi : (τ + k).im = 0
      · have hre : 0 < (τ + k).re := by
          rcases a1 with h | h
          · exact h
          · exact absurd hi h
        have hx : τ + k = (((τ + k).re : ℝ) : ℂ) := Complex.ext (by simp) (by simpa using hi)
        rw [j1, hx] at hτ
        have h3 : 0 < N * (τ + k).re - m := by
          rcases hτ with h | h
          · simpa using h
          · simp at h
        left
        rw [hx, show (N + ((m : ℝ) : ℂ) * (-1 / (((τ + k).re : ℝ) : ℂ)) : ℂ) = ((N - m / (τ + k).re : ℝ) : ℂ) by push_cast; ring, ofReal_re, sub_pos, div_lt_iff₀ hre]
        linarith
      · right
        rw [add_im, natCast_im, zero_add, im_ofReal_mul, neg_div, one_div, neg_im, inv_im]
        exact mul_ne_zero h2.ne' (neg_ne_zero.2 (div_ne_zero (neg_ne_zero.2 hi) (normSq_pos.2 h0).ne'))) hF
    rwa [hg] at hstep

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
