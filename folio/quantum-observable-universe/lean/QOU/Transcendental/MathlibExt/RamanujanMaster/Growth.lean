/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.MellinBarnes

/-!
# Growth of the series on `(0, ∞)`

The inverse Mellin integral along `Re s = c` is `O(x^{-c})`. Using it on both sides of a line gives convergence
of the Mellin transform at `0` and at `∞`.

Archimedean step: T3 `Admissible.exists_bound`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- Growth of the series on `(0, ∞)`: `F(x) = O(x^{-c})` for every `0 < c < δ`. -/
theorem Admissible.exists_bound (H : Admissible φ A P C δ) {F : ℝ → ℂ}
    (hF : ∀ x : ℝ, 0 < x →
      HasSum (fun k : ℕ => φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) (F x)) {c : ℝ}
    (hc0 : 0 < c) (hcδ : c < δ) : ∃ K : ℝ, 0 ≤ K ∧ ∀ x : ℝ, 0 < x → ‖F x‖ ≤ K * x ^ (-c) := by
  set L := ∫ y : ℝ, Real.exp (-((angle A - A) * |y|))
  have hL : 0 ≤ L := integral_nonneg fun _ => (Real.exp_pos _).le
  have hG : 0 < Real.Gamma c := Real.Gamma_pos_of_pos hc0
  have hC := H.basic.1
  have hcos := H.basic.2.2.2.2
  refine ⟨(2 * Real.pi)⁻¹ * (cG A c * (C * Real.exp (-(P * c)))) * L, ?_, fun x hx => ?_⟩
  · unfold cG; have := Real.pi_pos; positivity
  · rw [H.eq_mellinInv hx (hF x hx) hc0 hcδ, mellinInv, norm_smul]
    have E_zero : ∀ s : ℂ, R φ x 0 0 s = (x : ℂ) ^ (-s) • (Gamma s * φ (-s)) := fun s => by
      simp [R]; ring
    simp_rw [← E_zero]
    have h := (H.line_integrable hx (n := 0) (σ := c) (by simpa using hc0) hcδ (by simp)).2
    have hn : ‖(1 / (2 * Real.pi) : ℝ)‖ = (2 * Real.pi)⁻¹ := by
      rw [one_div, Real.norm_of_nonneg (by have := Real.pi_pos; positivity)]
    rw [hn]
    refine (mul_le_mul_of_nonneg_left h (by have := Real.pi_pos; positivity)).trans (le_of_eq ?_)
    simp only [M, Nat.cast_zero, add_zero, Finset.range_zero, Finset.prod_empty, div_one]
    ring

end Complex.RamanujanMaster
