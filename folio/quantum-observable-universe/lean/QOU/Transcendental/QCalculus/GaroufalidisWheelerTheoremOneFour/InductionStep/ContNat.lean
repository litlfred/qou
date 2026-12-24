/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InductionStep.ContStep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cont_nat`

Continuation of the cocycle of every matrix with lower left entry `c ≥ 0`, by induction on `c`.

Archimedean step: T3 `cont_nat`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant)

open scoped MatrixGroups

variable {n : ℕ}

theorem cont_nat (N : ℕ) : ∀ γ : SL(2, ℤ), γ 1 0 = N → (N = 0 → γ 1 1 = 1) → ∃ F F', CocycleCont (n := n) γ F F' := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro γ hc hd
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · exact ⟨_, _, cont_one γ (by simpa using hc) (hd rfl)⟩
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
    obtain ⟨F, F', hF⟩ := ih m.toNat (by omega) γ' (by rw [g10]; omega) (fun h => by
      have h0 : m = 0 := by omega
      have h1 := entries_det γ'
      rw [g10, g11, h0, mul_zero, sub_zero] at h1
      rw [g11]
      exact Int.eq_one_of_mul_eq_one_left hN'.le h1)
    have hstep := cont_step hF k fun τ hτ => by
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
        exact mul_ne_zero h2.ne' (neg_ne_zero.2 (div_ne_zero (neg_ne_zero.2 hi) (normSq_pos.2 h0).ne'))
    rw [hg] at hstep
    exact ⟨_, _, hstep⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
