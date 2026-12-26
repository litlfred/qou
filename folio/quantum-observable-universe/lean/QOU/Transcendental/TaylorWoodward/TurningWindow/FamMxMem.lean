/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWindow.AiryQuotLim

set_option autoImplicit false

/-!
# Passage from the far range to the Airy window: `Fam.mx_mem`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

/-- the number of the step where the two ranges meet -/
def meet (e t : ι → ℝ) (a₁ : ι → ℝ → ℝ) (Z : ℝ) (i : ι) : ℕ := ⌈Z / un e t a₁ i + t i / e i⌉₊

/-- its coordinate -/
def mx (e t : ι → ℝ) (a₁ : ι → ℝ → ℝ) (Z : ℝ) (i : ι) : ℝ := un e t a₁ i * (meet e t a₁ Z i - t i / e i)

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.mx_mem {Z : ℝ} (hZ : 0 < Z) : ∀ᶠ i in l, 0 < e i ∧ 0 < un e t a₁ i ∧ Z ≤ mx e t a₁ Z i ∧ mx e t a₁ Z i ≤ Z + un e t a₁ i ∧ |t i / e i| ≤ T := by
  have k : ∀ᶠ i in l, T * un e t a₁ i < Z := by
    have := H.un_lim.const_mul T
    rw [mul_zero] at this
    exact this.eventually (gt_mem_nhds hZ)
  filter_upwards [H.loc, H.un_pos, k] with i h1 h2 h3
  have e0 := h1.e0
  have τ : |t i / e i| ≤ T := by rw [abs_div, abs_of_pos e0, div_le_iff₀ e0]; exact h1.tT
  have b := abs_le.1 τ
  have z : T < Z / un e t a₁ i := by rwa [lt_div_iff₀ h2]
  have p : 0 ≤ Z / un e t a₁ i + t i / e i := by linarith
  have q1 := Nat.le_ceil (Z / un e t a₁ i + t i / e i)
  have q2 := (Nat.ceil_lt_add_one p).le
  have r : un e t a₁ i * (Z / un e t a₁ i) = Z := by field_simp
  refine ⟨e0, h2, ?_, ?_, τ⟩
  · calc Z = un e t a₁ i * (Z / un e t a₁ i) := r.symm
      _ ≤ _ := mul_le_mul_of_nonneg_left (by rw [meet]; linarith) h2.le
  · calc _ ≤ un e t a₁ i * (Z / un e t a₁ i + 1) := mul_le_mul_of_nonneg_left (by rw [meet]; linarith) h2.le
      _ = _ := by rw [mul_add, r, mul_one]

end

end QOU.TaylorWoodward.TurningPoint
