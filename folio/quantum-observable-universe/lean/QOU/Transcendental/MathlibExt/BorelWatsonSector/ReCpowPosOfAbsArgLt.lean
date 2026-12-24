import QOU.Transcendental.MathlibExt.BorelWatsonSector
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# `BorelWatsonSector`, step 2 of 4: `re_cpow_pos_of_abs_arg_lt`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 re_cpow_pos_of_abs_arg_lt
-/


namespace Borel

open Complex Set
open scoped Real


/-- **The fractional-power sector map (brick 4b-i).** For `0 < t` and `z ≠ 0` in
    the sector `|arg z| < π/(2t)`, the fractional power `z^t` lands in the open
    right half-plane. Since the source sector has opening `π/t` (which is `> π`
    precisely when `t < 1`), this is the opening-`>π` → half-plane contraction
    the Watson transport needs. -/
theorem re_cpow_pos_of_abs_arg_lt {z : ℂ} {t : ℝ} (hz : z ≠ 0) (ht : 0 < t)
    (harg : |z.arg| < Real.pi / (2 * t)) :
    0 < (z ^ (t : ℂ)).re := by
  rw [re_cpow_ofReal hz]
  apply mul_pos (Real.exp_pos _)
  apply Real.cos_pos_of_mem_Ioo
  have hbound : |z.arg * t| < Real.pi / 2 := by
    rw [abs_mul, abs_of_pos ht]
    have h := mul_lt_mul_of_pos_right harg ht
    have hsimp : Real.pi / (2 * t) * t = Real.pi / 2 := by
      field_simp [ht.ne']
    rwa [hsimp] at h
  exact abs_lt.mp hbound


end Borel
