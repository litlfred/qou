/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.OnePole
import QOU.Transcendental.MathlibExt.RamanujanMaster.Remainder
import QOU.Transcendental.MathlibExt.RamanujanMaster.LineIndependence
import Mathlib.Analysis.MellinTransform

/-!
# The series as an inverse Mellin integral

Summing the residues at `0, -1, -2, …` turns `Σ φ(k)(-x)^k/k!` into the integral of `Γ(s) φ(-s) x^{-s}` along a
vertical line.

Archimedean step: T3 `Admissible.eq_mellinInv`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- **Mellin–Barnes form.** For every `0 < c < δ` the series is the inverse Mellin transform of
`Γ(s) φ(-s)` on the line `Re s = c`. -/
theorem Admissible.eq_mellinInv (H : Admissible φ A P C δ) {F : ℝ → ℂ} {x : ℝ} (hx : 0 < x)
    (hF : HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) (F x)) {c : ℝ}
    (hc0 : 0 < c) (hcδ : c < δ) : F x = mellinInv c (fun s => Gamma s * φ (-s)) x := by
  have hbase : ∀ c : ℝ, 0 < c → c < 1 → c < δ →
      ∫ y : ℝ, R φ x 0 0 (c + y * I) = 2 * Real.pi * F x := by
    intro c hc0' hc1' hc2'
    have hsum : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n,
        2 * Real.pi * (φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ))) atTop
        (𝓝 (∫ y : ℝ, R φ x 0 0 (c + y * I))) := by
      have h : ∀ n : ℕ, ∑ k ∈ Finset.range n, 2 * Real.pi * (φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ))
          = (∫ y : ℝ, R φ x 0 0 (c + y * I)) - ∫ y : ℝ, R φ x n n ((c - n : ℝ) + y * I) := by
        intro n
        have h1 := Finset.sum_range_sub' (fun k : ℕ => ∫ y : ℝ, R φ x k k ((c - k : ℝ) + y * I)) n
        rw [Finset.sum_congr rfl fun k _ => H.step hx hc0' hc1' hc2' k] at h1
        simpa using h1
      simp_rw [h]
      simpa using (tendsto_const_nhds (x := ∫ y : ℝ, R φ x 0 0 (c + y * I))).sub
        (H.tendsto_remainder hx hc0' hc1' hc2')
    refine tendsto_nhds_unique hsum ?_
    exact (hF.mul_left (2 * Real.pi : ℂ)).tendsto_sum_nat
  have hall : ∫ y : ℝ, R φ x 0 0 (c + y * I) = 2 * Real.pi * F x := by
    have hm : 0 < min c 1 := lt_min hc0 one_pos
    have h1 : min c 1 / 2 < c := (half_lt_self hm).trans_le (min_le_left _ _)
    rw [H.line_indep hx (half_pos hm) h1 hcδ]
    exact hbase _ (half_pos hm) ((half_lt_self hm).trans_le (min_le_right _ _)) (h1.trans hcδ)
  have E_zero : ∀ s : ℂ, R φ x 0 0 s = (x : ℂ) ^ (-s) • (Gamma s * φ (-s)) := fun s => by
    simp [R]; ring
  unfold mellinInv
  simp_rw [← E_zero]
  rw [hall, real_smul]
  have : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  push_cast; field_simp

end Complex.RamanujanMaster
