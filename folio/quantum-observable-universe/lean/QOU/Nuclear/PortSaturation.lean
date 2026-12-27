/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# QOU.Nuclear.PortSaturation — largest bond sets saturate every nucleon when a 3-factor exists

Bean qou-6ldx; probe `computations/probes/port_saturation_split/`. With at most three occupied
bonds per nucleon (`QOU.Nuclear.NeutralBondBudget`), the bond ends add up to at most `3A`.
A placement reaches that total exactly when every nucleon has three bonds. So if one placement
has three bonds at every nucleon (a 3-factor), every placement with the largest number of bonds
does too: equal-energy ground states fill all six ports of every nucleon.
-/

open Finset

namespace QOU.Nuclear.PortSaturation

variable {ι : Type*} [Fintype ι]

/-- The bond ends of a placement with at most `b` bonds per nucleon add up to at most `b·A`. -/
theorem sum_le (b : ℕ) (f : ι → ℕ) (h : ∀ v, f v ≤ b) : ∑ v, f v ≤ b * Fintype.card ι := by
  calc ∑ v, f v ≤ ∑ _v : ι, b := sum_le_sum fun v _ => h v
    _ = b * Fintype.card ι := by simp [mul_comm]

/-- **Reaching the total forces saturation.** If every nucleon has at most `b` bonds and the
bond ends add up to `b·A`, every nucleon has exactly `b`. -/
theorem eq_of_sum_eq (b : ℕ) (f : ι → ℕ) (h : ∀ v, f v ≤ b)
    (hsum : ∑ v, f v = b * Fintype.card ι) (v : ι) : f v = b := by
  by_contra hne
  have hlt : f v < b := lt_of_le_of_ne (h v) hne
  have : ∑ w, f w < ∑ _w : ι, b :=
    sum_lt_sum (fun w _ => h w) ⟨v, mem_univ v, hlt⟩
  simp only [sum_const, card_univ] at this
  have hc : Fintype.card ι • b = b * Fintype.card ι := by simp [mul_comm]
  rw [hc] at this
  omega

/-- **Largest placements saturate when a full one exists.** Let `g` be a placement with exactly
`b` bonds at every nucleon, and `f` one with at most `b` everywhere and at least as many bond
ends as `g`. Then `f` also has exactly `b` bonds at every nucleon. -/
theorem saturated_of_ge_full (b : ℕ) (f g : ι → ℕ) (hf : ∀ v, f v ≤ b) (hg : ∀ v, g v = b)
    (hge : ∑ v, g v ≤ ∑ v, f v) (v : ι) : f v = b := by
  have hg' : ∑ v, g v = b * Fintype.card ι := by
    simp [hg, mul_comm]
  exact eq_of_sum_eq b f hf (le_antisymm (sum_le b f hf) (hg' ▸ hge)) v

end QOU.Nuclear.PortSaturation
