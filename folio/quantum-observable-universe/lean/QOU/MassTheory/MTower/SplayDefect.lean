import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring

/-!
# M_tower front F3c — splay defect of the colour-tower mass (bean qou-splp item (A))

Probe-side Lean for `computations/probes/mtower/f3c_splay_probe.py` (epic `qou-mfx2`).

Setting: `f = h · ln ∘ E` with `E > 0` (F13: `f = −Li₂^q(−·) = h ln E`, `E(x) = ∏(1 + x q^{−(2m+1)})`),
slot arguments `x = 1/R̂` that multiply over connected-sum pieces.

* `log_extensive`: `h ln(a b) = h ln a + h ln b` — the plain-log form is additive over pieces.
* `f_extensive_coord`: if `E u = x` then `f u = h ln x` — `u = E⁻¹(x)` is the extensive coordinate.
* `splay_defect`: `f(a b) − f a − f b = h ln(E(a b)/(E a · E b))` — the splay defect is the
  connected (second Ursell) part of `ln E` under multiplicative composition.

No `sorry`, no axiom.
-/

namespace QOU.MTowerF3c

theorem log_extensive (h a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    h * Real.log (a * b) = h * Real.log a + h * Real.log b := by
  rw [Real.log_mul ha.ne' hb.ne']; ring

theorem f_extensive_coord (E : ℝ → ℝ) (h u x : ℝ) (hu : E u = x) :
    h * Real.log (E u) = h * Real.log x := by
  rw [hu]

theorem splay_defect (E : ℝ → ℝ) (hE : ∀ t, 0 < E t) (h a b : ℝ) :
    h * Real.log (E (a * b)) - h * Real.log (E a) - h * Real.log (E b)
      = h * Real.log (E (a * b) / (E a * E b)) := by
  rw [Real.log_div (hE _).ne' (mul_pos (hE a) (hE b)).ne', Real.log_mul (hE a).ne' (hE b).ne']
  ring

end QOU.MTowerF3c
