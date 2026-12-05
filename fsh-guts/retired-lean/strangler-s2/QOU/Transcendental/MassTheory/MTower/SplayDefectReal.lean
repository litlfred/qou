import QOU.MassTheory.MTower.SplayDefect
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` Instantiation of `SplayDefect` (`ℝ`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SplayDefect.lean`.
-/

set_option autoImplicit false

namespace QOU.MTowerF3c

theorem log_extensive (h a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    h * Real.log (a * b) = h * Real.log a + h * Real.log b :=
  map_extensive Real.log (Real.log_mul ha.ne' hb.ne') h

theorem f_extensive_coord (E : ℝ → ℝ) (h u x : ℝ) (hu : E u = x) :
    h * Real.log (E u) = h * Real.log x :=
  f_extensive_coord_gen Real.log E h u x hu

theorem splay_defect (E : ℝ → ℝ) (hE : ∀ t, 0 < E t) (h a b : ℝ) :
    h * Real.log (E (a * b)) - h * Real.log (E a) - h * Real.log (E b)
      = h * Real.log (E (a * b) / (E a * E b)) :=
  splay_defect_div Real.log E h a b
    (Real.log_mul (hE a).ne' (hE b).ne')
    (Real.log_div (hE (a * b)).ne' (mul_pos (hE a) (hE b)).ne')

end QOU.MTowerF3c
