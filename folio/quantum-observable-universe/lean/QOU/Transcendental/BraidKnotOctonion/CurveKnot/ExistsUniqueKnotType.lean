/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.DeltaEquivOfFine
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# A continuous closed curve with fine data has exactly one knot type

`FineData.existsUnique_isKnotTypeOf`: for a continuous `γ : ℝ → E` with `FineData γ δ h` and
`h > 0`, exactly one link type `K` is the type of every sufficiently fine inscribed polygon.
Equally spaced times `i / (m + 1)`, with `1 / (m + 1)` at most the mesh, give a fine sample of
every positive mesh; two candidate types agree on one sample fine for both meshes.

Archimedean step: T3 FineData.existsUnique_isKnotTypeOf

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A continuous closed curve with fine data has exactly one knot type.** -/
theorem FineData.existsUnique_isKnotTypeOf {γ : ℝ → E} {δ h : ℝ} (hc : Continuous γ)
    (hD : FineData γ δ h) (hh : 0 < h) : ∃! K, IsKnotTypeOf γ K := by
  -- equally spaced samples
  have hex : ∀ {h : ℝ}, 0 < h → ∃ (m : ℕ) (_ : 2 ≤ m) (σ : Fin (m + 1) → ℝ), IsFineSample σ h := by
    intro h hh
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / h)
    set m := max N 2
    have hm : (N : ℝ) ≤ m := by exact_mod_cast le_max_left N 2
    have hpos : (0 : ℝ) < m + 1 := by positivity
    have hstep : 1 / ((m : ℝ) + 1) ≤ h := by
      rw [div_le_iff₀ hpos]
      have := (div_lt_iff₀ hh).mp hN
      nlinarith
    refine ⟨m, le_max_right N 2, fun i => (i : ℝ) / (m + 1), ⟨?_, ?_, ?_, ?_⟩⟩
    · intro i j hij
      exact div_lt_div_of_pos_right (by exact_mod_cast hij) hpos
    · intro i hi
      have hv := Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
      simp only [hv, Nat.cast_add, Nat.cast_one]
      rw [← sub_div, add_sub_cancel_left]; exact hstep
    · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
      rw [div_lt_one hpos]; linarith
    · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
      rw [show (1 : ℝ) - m / (m + 1) = 1 / (m + 1) by field_simp; ring]
      exact hstep
  obtain ⟨m₀, hm₀, σ₀, hS₀⟩ := hex hh
  refine ⟨Quotient.mk _ (knotOf _ (hD.isSimple_inscribed hm₀ hS₀)), ⟨h, hh,
    fun m hm σ hS hP => Quotient.sound (hD.deltaEquiv_of_fine hc hm hm₀ hS hS₀)⟩, ?_⟩
  rintro K ⟨h', h'pos, hK⟩
  obtain ⟨m, hm, σ, hS⟩ := hex (lt_min hh h'pos)
  have hS₁ := hS.of_le (min_le_left h h')
  rw [← hK m hm σ (hS.of_le (min_le_right h h')) (hD.isSimple_inscribed hm hS₁)]
  exact Quotient.sound (hD.deltaEquiv_of_fine hc hm hm₀ hS₁ hS₀)

end QOU.MathlibExt.PL
