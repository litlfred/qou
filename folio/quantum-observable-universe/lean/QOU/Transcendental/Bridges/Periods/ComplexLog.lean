import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# QOU.Transcendental.Bridges.Periods.ComplexLog — `Complex.arg` names the argument atlas

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:00Z:
"same infra for branch cuts?"): the imaginary part of `log` on `ℚ(i)ˣ` is the
cut atlas `QOU.Core.ArgAtlas.argAtlas`, with the branch cut `2π` as a jump.
This bridge identifies the right-half-plane patch with Mathlib's principal
argument.

Human statements:
* for rationals `m, s` and `y² < 1`, the tower `m·π + s·arctan y` has real
  value `m·π + s·arctan y` (`value_piArctan`);
* for real `a > 0`, `arg (a + bi) = arctan (b/a)` (`arg_eq_arctan_div`);
* for rationals `a > 0` and `b`, `arg (a + bi)` and `Im log (a + bi)` are the real
  value of the right-patch tower of the argument atlas (`arg_eq_value_right`,
  `log_im_eq_value_right`). At the real place this checks the sector formulas
  of the right patch against each other: `arctan (b/a) = π/2 − arctan (a/b)`
  for `0 < a < b` and `= −π/2 − arctan (a/b)` for `0 < a < −b`
  (`Real.arctan_inv_of_pos`, `Real.arctan_inv_of_neg`), and `arctan (±1) = ±π/4`;
* on the first and fourth quadrants the top and bottom patches agree with the
  right patch (winding `0`), so they too give `arg (a + bi)` there
  (`arg_eq_value_top_of_re_pos`, `arg_eq_value_bottom_of_re_pos`).

Not bridged here: the top, left and bottom patches at points with `a ≤ 0`
(where `Complex.arg` would be compared through the sector formulas of the
upper, left and lower sectors); in particular the left patch, whose value on
the third quadrant is `arg (a + bi) + 2π`, is not checked against Mathlib.

Archimedean step: T2 value_piArctan

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex

/-- **Bridge.** For rationals `m, s` and `y² < 1`,
`value (piArctan m s y) = m·π + s·arctan y`. -/
theorem value_piArctan (m s y : ℚ) (hy : y ^ 2 < 1) :
    value (piArctan m s y hy) = m * Real.pi + s * Real.arctan y := by
  have hlim := ((tendsto_realise piStep).const_mul (m : ℝ)).add
    ((tendsto_realise (arctanStep y hy)).const_mul (s : ℝ))
  rw [← pi_eq_value, ← arctan_eq_value y hy] at hlim
  have h3 := tendsto_realise (piArctan m s y hy)
  have h4 : (fun n => ((piArctan m s y hy).realStage n : ℝ)) = fun n =>
      (m : ℝ) * (piStep.realStage n : ℝ) + (s : ℝ) * ((arctanStep y hy).realStage n : ℝ) := by
    funext n
    rw [piArctan_realStage]
    push_cast
    ring
  rw [h4] at h3
  exact tendsto_nhds_unique h3 hlim

/-- For real `a > 0`, the principal argument of `a + bi` is `arctan (b/a)`. -/
theorem arg_eq_arctan_div (a b : ℝ) (ha : 0 < a) :
    arg ((a : ℂ) + (b : ℂ) * I) = Real.arctan (b / a) := by
  have hre : 0 < ((a : ℂ) + (b : ℂ) * I).re := by simpa using ha
  have habs : |arg ((a : ℂ) + (b : ℂ) * I)| < Real.pi / 2 :=
    abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  have htan := tan_arg ((a : ℂ) + (b : ℂ) * I)
  simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
    add_zero, add_im, mul_im, zero_add] at htan
  rw [← htan, Real.arctan_tan (abs_lt.mp habs).1 (abs_lt.mp habs).2]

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

/-- **Bridge.** For rationals `a > 0` and `b`, the imaginary part of the principal
logarithm of `a + bi` is the real value of the right-patch tower. -/
theorem log_im_eq_value_right (z : ℚ × ℚ) (hz : 0 < z.1) :
    (log ((z.1 : ℂ) + (z.2 : ℂ) * I)).im = value (argStep ArgPatch.right z) := by
  rw [log_im, arg_eq_value_right z hz]

/-- On an overlap with the right patch where the winding is `0`, patch `p` has
the same real value as the right patch (the stages are equal). -/
theorem value_eq_right_of_overlap (p : ArgPatch) (z : ℚ × ℚ) (hp : p.dom z)
    (hz : 0 < z.1) (hw : ArgPatch.winding p ArgPatch.right = 0) :
    value (argStep p z) = value (argStep ArgPatch.right z) := by
  refine value_eq_of_agree _ _ ?_
  have : (argStep p z).realStage = (argStep ArgPatch.right z).realStage := funext fun n => by
    rw [argStep_overlap p ArgPatch.right z hp hz n, argJump, hw]
    ring
  rw [this]
  exact QOU.Core.Atlas.Agree.refl _

/-- **Bridge on the first quadrant.** For rationals `a, b > 0`, `arg (a + bi)` is
also the real value of the top-patch tower. -/
theorem arg_eq_value_top_of_re_pos (z : ℚ × ℚ) (ha : 0 < z.1) (hb : 0 < z.2) :
    arg ((z.1 : ℂ) + (z.2 : ℂ) * I) = value (argStep ArgPatch.top z) := by
  rw [value_eq_right_of_overlap ArgPatch.top z hb ha rfl, arg_eq_value_right z ha]

/-- **Bridge on the fourth quadrant.** For rationals `a > 0 > b`, `arg (a + bi)` is
also the real value of the bottom-patch tower. -/
theorem arg_eq_value_bottom_of_re_pos (z : ℚ × ℚ) (ha : 0 < z.1) (hb : z.2 < 0) :
    arg ((z.1 : ℂ) + (z.2 : ℂ) * I) = value (argStep ArgPatch.bottom z) := by
  rw [value_eq_right_of_overlap ArgPatch.bottom z hb ha rfl, arg_eq_value_right z ha]

end QOU.Transcendental.Bridges.Periods.ComplexLog
