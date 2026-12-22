import QOU.Transcendental.Bridges.Periods.ComplexLog.ArgEqArctanDiv
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `ComplexLog`, step 3 of 7: `arg_eq_value_right`

Split from `QOU.Transcendental.Bridges.Periods.ComplexLog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_eq_value_right
-/


namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex


/-- **Bridge.** For rationals `a > 0` and `b`, `arg (a + bi)` is the real value of
the right-patch tower of the argument atlas. -/
theorem arg_eq_value_right (z : ℚ × ℚ) (hz : 0 < z.1) :
    arg ((z.1 : ℂ) + (z.2 : ℂ) * I) = value (argStep ArgPatch.right z) := by
  obtain ⟨a, b⟩ := z
  simp only at hz ⊢
  have hcast : ((a : ℂ) + (b : ℂ) * I) = (((a : ℝ) : ℂ) + ((b : ℝ) : ℂ) * I) := by
    push_cast; rfl
  rw [hcast, arg_eq_arctan_div _ _ (by exact_mod_cast hz), argStep, sectorStep,
    value_piArctan]
  simp only [sectorM, sectorS, sectorY, ArgPatch.sheet]
  have ha : (0 : ℝ) < a := by exact_mod_cast hz
  by_cases h1 : |b| < a
  · -- sector `|b| < a`: the formula is `arctan (b/a)` itself
    have hs : ¬ (b < 0 ∧ ¬ |b| < a) := fun h => h.2 h1
    simp only [if_pos h1, if_neg hs]
    push_cast
    ring
  by_cases h2 : |a| < b
  · -- sector `0 < a < b`: `π/2 − arctan (a/b)`
    have hb : 0 < b := lt_of_le_of_lt (abs_nonneg a) h2
    have hs : ¬ (b < 0 ∧ ¬ |b| < a) := fun h => absurd h.1 (not_lt.mpr hb.le)
    simp only [if_neg h1, if_pos h2, if_neg hs]
    have hb' : (0 : ℝ) < b := by exact_mod_cast hb
    have hab : (0 : ℝ) < (a : ℝ) / (b : ℝ) := div_pos ha hb'
    rw [← inv_div, Real.arctan_inv_of_pos hab]
    push_cast
    ring
  have h3 : ¬ |b| < -a := fun h => by linarith [abs_nonneg b]
  by_cases h4 : |a| < -b
  · -- sector `0 < a < −b`: `3π/2 − arctan (a/b)` minus one turn
    have hb : b < 0 := by linarith [abs_nonneg a]
    have hs : b < 0 ∧ ¬ |b| < a := ⟨hb, h1⟩
    simp only [if_neg h1, if_neg h2, if_neg h3, if_pos h4, if_pos hs]
    have hab : (a : ℝ) / (b : ℝ) < 0 := div_neg_of_pos_of_neg ha (by exact_mod_cast hb)
    rw [← inv_div, Real.arctan_inv_of_neg hab]
    push_cast
    ring
  -- the diagonals `b = ±a`
  have hle : |b| ≤ a := by
    rw [abs_of_pos hz] at h2 h4
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have habs : |b| = a := le_antisymm hle (not_lt.mp h1)
  rcases (abs_eq hz.le).mp habs with hb | hb
  · -- `b = a`: `π/4 = arctan 1`
    have h5 : a = b ∧ 0 < a := ⟨hb.symm, hz⟩
    have hs : ¬ (b < 0 ∧ ¬ |b| < a) := fun h => by linarith [h.1]
    simp only [if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_pos h5, if_neg hs]
    rw [hb, div_self ha.ne', Real.arctan_one]
    push_cast
    ring
  · -- `b = −a`: `7π/4` minus one turn, `−π/4 = arctan (−1)`
    have h5 : ¬ (a = b ∧ 0 < a) := fun h => by linarith [h.1]
    have h6 : ¬ (a = -b ∧ a < 0) := fun h => by linarith [h.2]
    have h7 : ¬ (a = b ∧ a < 0) := fun h => by linarith [h.2]
    have hs : b < 0 ∧ ¬ |b| < a := ⟨by linarith, h1⟩
    simp only [if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_neg h5, if_neg h6, if_neg h7,
      if_pos hs]
    rw [hb]
    push_cast
    rw [neg_div, div_self ha.ne', Real.arctan_neg, Real.arctan_one]
    ring


end QOU.Transcendental.Bridges.Periods.ComplexLog
