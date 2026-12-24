import QOU.Core.KashaevLevelProduct
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# QOU.Transcendental.BraidKnotOctonion.KashaevRotationReading — the rotation sequence is `(sin, cos)`

Bean `qou-tnz7` (tiny-Transcendental swarm, Kashaev asymptotics family).

`QOU.Core.KashaevLevelProduct.rot C S` is the orbit of `(0, 1)` under the rotation
`(x, w) ↦ (C x + S w, C w − S x)`, defined over any commutative ring. The Gaussian tail of
the Kashaev terms is proved there with no analysis (`rot_tail_le`: past the saddle,
`x_{m+i} ≤ x_m ∏_{l<i} (1 − (α + l S) S)`, a q-Gaussian). This file supplies the single
identification that turns those statements into statements about `sin` and `cos`:
at `C = cos h`, `S = sin h` the orbit is `(sin jh, cos jh)`, by angle addition.

With `h = π/N` the Kashaev factor is `y_j = (2 sin(jπ/N))² = 4 x_j²`, so the q-Gaussian
bounds the Kashaev terms. The comparison `1 − u ≤ e^{−u}` that turns the q-Gaussian
into `exp(−α S i − S² i(i−1)/2)` is a separate archimedean step and is not used here.

Archimedean step: T2 rot_cos_sin (angle addition for `sin` and `cos`).

No empirical value enters this file.
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Core.KashaevLevelProduct

/-- **The rotation orbit at `(cos h, sin h)` is `(sin jh, cos jh)`.** -/
theorem rot_cos_sin (h : ℝ) (j : ℕ) :
    rot (Real.cos h) (Real.sin h) j = (Real.sin (j * h), Real.cos (j * h)) := by
  induction j with
  | zero => simp
  | succ j ih =>
    ext
    · rw [rot_succ_fst, ih]
      push_cast
      rw [add_mul, one_mul, Real.sin_add]
      ring
    · rw [rot_succ_snd, ih]
      push_cast
      rw [add_mul, one_mul, Real.cos_add]
      ring

end QOU.Knot.FigureEightVolume
