/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.EichlerSum
import QOU.Transcendental.MathlibExt.PoincareSphere.AbelLimit
import QOU.Transcendental.MathlibExt.PoincareSphere.GaussValue
import QOU.Transcendental.MathlibExt.PoincareSphere.SurgeryInvariant

/-!
# The quantum invariant of the Poincaré sphere as an Eichler integral (Hikami 2005, Theorem 10)

Let `χ` be the odd function modulo `60` with the value `-1` at `1, 11, 19, 29` and `1` at
`31, 41, 49, 59`, and let `Φ(τ) = ∑_{n ≥ 0} χ(n) e^{πi n² τ/60}` for `Im τ > 0`. For `N ≥ 2`

`e^{2πi/N} (e^{2πi/N} - 1) τ_N(Σ(2, 3, 5)) = 1 + (1/2) e^{-πi/(60N)} lim_{y ↓ 0} Φ(1/N + i y)`.

Here `τ_N` is the Reshetikhin-Turaev invariant, defined by the sum over the colours of the surgery link
with framings `0; -2, 3, 5` (`surgeryInvariant`), and not by a formula for Seifert spaces.

1. Over a commutative ring with a suitable root of unity the surgery sum, multiplied by three quadratic
   Gauss sums, is a fourth Gauss sum times `120 N - e^{-πi/(60N)} ∑_{n < 60N} n χ(n) e^{πi n²/(60N)}`
   (`MathlibExt.PoincareSphere.IsRoot.surgerySum_eq`).
2. The Gauss sums have the values `√(2M) e^{∓πi/4}` (`sum_exp_neg_sq`).
3. The limit of `Φ` is the mean value `-(1/(60N)) ∑_{n < 60N} n χ(n) e^{πi n²/(60N)}`
   (`tendsto_tsum_exp_sq`).

Archimedean step: T3 hikami_theorem_10 (the limit of the Eichler integral at a rational point).

-- Ref: [hikami2005brieskorn] Theorem 10, equations (2.2), (5.5), (5.6).
-/

set_option autoImplicit false

namespace QOU.Transcendental.HikamiPoincareSphere

open Complex Filter Topology MathlibExt.PoincareSphere Finset

/-- **Hikami 2005, Theorem 10.** For `N ≥ 2` the Reshetikhin-Turaev invariant `τ_N` of the Poincaré
sphere, given by the surgery with framings `0; -2, 3, 5`, satisfies
`e^{2πi/N} (e^{2πi/N} - 1) τ_N = 1 + (1/2) e^{-πi/(60N)} Φ(1/N)`, where `Φ(1/N)` is the limit at `1/N`,
from the upper half-plane, of the convergent series `Φ(τ) = ∑ χ(n) e^{πi n² τ/60}`.

Cited result: arxiv-math-ph-0405028v2#theorem:10 -/
theorem hikami_theorem_10 {N : ℕ} (hN : 2 ≤ N) :
    (∀ y : ℝ, 0 < y → Summable fun n : ℕ =>
      (chi n : ℂ) * cexp (Real.pi * I * (n : ℂ) ^ 2 * (1 / N + y * I) / 60)) ∧
    ∃ Φ : ℂ,
      Tendsto (fun y : ℝ => ∑' n : ℕ,
        (chi n : ℂ) * cexp (Real.pi * I * (n : ℂ) ^ 2 * (1 / N + y * I) / 60)) (𝓝[>] 0) (𝓝 Φ) ∧
      cexp (2 * Real.pi * I / N) * (cexp (2 * Real.pi * I / N) - 1) * surgeryInvariant N (-2) 3 5
        = 1 + 1 / 2 * cexp (-(Real.pi * I / (60 * N))) * Φ := by
  have hNpos : 0 < N := by omega
  obtain ⟨h, hE⟩ := isRoot_root hNpos
  have hNc : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hNpos.ne'
  -- the coefficients
  let C : ℕ → ℂ := fun n => (chi n : ℂ) * E (root N) (n ^ 2)
  have hC : ∀ n, C (n + N * 60) = C n := fun n => by
    have h1 : chi ((n + N * 60 : ℕ) : ℤ) = chi n := by
      rw [show ((n + N * 60 : ℕ) : ℤ) = 60 * N + n by push_cast; ring, chi_add]
    simp only [C, h1]
    rw [h.E_eq (x := ((n + N * 60 : ℕ) : ℤ) ^ 2) (y := (n : ℤ) ^ 2)
      ⟨n + 30 * N, by push_cast; ring⟩]
  have hodd : ∀ n : ℤ, chi (-n) = -chi n := fun n => by
    simp only [chi]
    split_ifs <;> omega
  have hC0 : ∑ j ∈ range (N * 60), C j = 0 := by
    have hper : Function.Periodic (fun n : ℤ => (chi n : ℂ) * E (root N) (n ^ 2))
        ((N * 60 : ℕ) : ℤ) := fun n => by
      have h1 : chi (n + ((N * 60 : ℕ) : ℤ)) = chi n := by
        rw [show n + ((N * 60 : ℕ) : ℤ) = 60 * N + n by push_cast; ring, chi_add]
      simp only [h1]
      rw [h.E_eq (x := (n + ((N * 60 : ℕ) : ℤ)) ^ 2) (y := n ^ 2) ⟨n + 30 * N, by push_cast; ring⟩]
    have h1 := MathlibExt.PeriodicSum.sum_neg (by positivity) hper
    simp only [hodd, neg_sq, Int.cast_neg, neg_mul, sum_neg_distrib] at h1
    have h2 : (2 : ℂ) * ∑ j ∈ range (N * 60), C j = 0 := by
      linear_combination -h1
    exact (mul_eq_zero.mp h2).resolve_left two_ne_zero
  obtain ⟨hs, hlim⟩ := tendsto_tsum_exp_sq (by positivity) hC hC0
  have hterm : ∀ (y : ℝ) (n : ℕ),
      (chi n : ℂ) * cexp (Real.pi * I * (n : ℂ) ^ 2 * (1 / N + y * I) / 60)
        = C n * (Real.exp (-(Real.pi / 60 * y) * (n : ℝ) ^ 2) : ℂ) := fun y n => by
    simp only [C]
    rw [hE, ofReal_exp, mul_assoc (chi n : ℂ), ← Complex.exp_add]
    congr 2
    push_cast
    field_simp
    linear_combination (n ^ 2 * N * y : ℂ) * I_sq
  have hscale : Tendsto (fun y : ℝ => Real.pi / 60 * y) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have h1 := ((tendsto_id (α := ℝ) (x := 𝓝 0)).const_mul (Real.pi / 60)).mono_left
        (nhdsWithin_le_nhds (s := Set.Ioi (0 : ℝ)))
      simpa using h1
    · filter_upwards [self_mem_nhdsWithin] with y hy
      exact mul_pos (by positivity) (Set.mem_Ioi.mp hy)
  refine ⟨fun y hy => ?_, -(∑ n ∈ range (N * 60), (n : ℂ) * C n) / ((N * 60 : ℕ) : ℂ), ?_, ?_⟩
  · simp only [hterm]
    exact hs _ (by positivity)
  · simp only [hterm]
    exact hlim.comp hscale
  -- the Gauss sums
  have hG : ∀ (c : ℤ) (p : ℕ), 0 < p → c * p = 30 →
      gauss N (root N) c p = (√(2 * (p * N) : ℕ) : ℂ) * cexp (-(Real.pi * I / 4)) := by
    intro c p hp hcp
    rw [← sum_exp_neg_sq (Nat.mul_pos hp hNpos), gauss, show p * (2 * N) = 2 * (p * N) by ring]
    refine sum_congr rfl fun x _ => ?_
    have hpc : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne'
    have hcp' : (c : ℂ) * p = 30 := by exact_mod_cast hcp
    rw [hE]
    congr 1
    push_cast
    field_simp
    linear_combination -2 * (x : ℂ) ^ 2 * hcp'
  have hG2 : gauss N (root N) (-15) 2 = (√(2 * (2 * N) : ℕ) : ℂ) * cexp (Real.pi * I / 4) := by
    have h1 := congrArg (starRingEnd ℂ) (sum_exp_neg_sq (Nat.mul_pos two_pos hNpos))
    rw [map_sum, map_mul, conj_ofReal, ← Complex.exp_conj] at h1
    simp only [← Complex.exp_conj, map_neg, map_div₀, map_mul, conj_ofReal, conj_I, map_pow,
      map_natCast, map_ofNat] at h1
    rw [show Real.pi * I / 4 = -(Real.pi * -I / 4) by ring, ← h1, gauss,
      show 2 * (2 * N) = 2 * (2 * N) from rfl]
    refine sum_congr rfl fun x _ => ?_
    rw [hE]
    congr 1
    push_cast
    field_simp
    ring
  have hG3 := hG 10 3 (by norm_num) (by norm_num)
  have hG5 := hG 6 5 (by norm_num) (by norm_num)
  have hG1 := hG 1 30 (by norm_num) (by norm_num)
  obtain ⟨e, he⟩ : ∃ e, e = cexp (-(Real.pi * I / 4)) := ⟨_, rfl⟩
  have he0 : e ≠ 0 := by rw [he]; exact Complex.exp_ne_zero _
  have he1 : cexp (Real.pi * I / 4) * e = 1 := by rw [he, ← Complex.exp_add]; simp
  have hprod : gauss N (root N) (-15) 2 * gauss N (root N) 10 3 * gauss N (root N) 6 5
      = 2 * N * gauss N (root N) 1 30 := by
    have hr : √((2 * (2 * N) : ℕ) : ℝ) * √((2 * (3 * N) : ℕ) : ℝ) * √((2 * (5 * N) : ℕ) : ℝ)
        = 2 * N * √((2 * (30 * N) : ℕ) : ℝ) := by
      rw [← Real.sqrt_mul (Nat.cast_nonneg _), ← Real.sqrt_mul (by positivity),
        show ((2 * (2 * N) : ℕ) : ℝ) * ((2 * (3 * N) : ℕ) : ℝ) * ((2 * (5 * N) : ℕ) : ℝ)
          = (2 * N) ^ 2 * ((2 * (30 * N) : ℕ) : ℝ) by push_cast; ring,
        Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
    have hrc := congrArg (fun x : ℝ => (x : ℂ)) hr
    simp only [ofReal_mul, ofReal_natCast, ofReal_ofNat] at hrc
    rw [hG2, hG3, hG5, hG1, ← he]
    linear_combination (cexp (Real.pi * I / 4) * e ^ 2) * hrc
      + 2 * N * (√((2 * (30 * N) : ℕ) : ℝ) : ℂ) * e * he1
  have hg0 : gauss N (root N) 1 30 ≠ 0 := by
    rw [hG1, ← he]
    exact mul_ne_zero (ofReal_ne_zero.mpr (Real.sqrt_pos.mpr (by positivity)).ne') he0
  have hsur := h.surgerySum_eq
  rw [hprod] at hsur
  have hV : ∑ n ∈ range (N * 60), (n : ℂ) * C n = eichlerSum N (root N) := by
    rw [eichlerSum]; exact sum_congr rfl fun n _ => by simp only [C]; ring
  have hEm : E (root N) (-1) = cexp (-(Real.pi * I / (60 * N))) := by
    rw [hE]; congr 1; push_cast; ring
  have hS : surgerySum N (root N) * 30
      = N * (120 * N - E (root N) (-1) * eichlerSum N (root N)) := by
    refine mul_left_cancel₀ (mul_ne_zero (mul_ne_zero (by norm_num : (8 : ℂ) ≠ 0)
      (pow_ne_zero 2 hNc)) hg0) ?_
    linear_combination hsur
  rw [surgeryInvariant_poincare hN, hV, ← hEm]
  push_cast
  field_simp
  linear_combination 4 * hS

end QOU.Transcendental.HikamiPoincareSphere
