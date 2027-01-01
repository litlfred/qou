import QOU.Transcendental.MathlibExt.StateAxis.MirrorRate
import QOU.Transcendental.MathlibExt.StateAxis.SaddleRate
import QOU.Transcendental.MathlibExt.StateAxis.SaddleNegOne

/-!
# The third saddle is smaller

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 rate_sum
-/

set_option autoImplicit false

namespace Complex.StateAxis

open Complex.StateHeight
open QOU.MathlibExt (cLiTwo)


/-- The rate at the saddle `−1 + ic` plus that at the critical point of the mirror image is negative. This is the distance of the
first singularity above the real axis. -/
theorem rate_sum {z : ℂ} {p c : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1.32 < p) (p2 : p < 1.33) (hz : z.im = 3 / (2 * Real.pi) * Real.log p)
    (x1 : -(7 / 10) < z.re) (x2 : z.re < -(2 / 3)) (hc : c = 3 / Real.pi * Real.log p) :
    -4 ≤ upper 2 (-1) (-1 + c * I) - Real.pi / 4 + ((action 1 2 0 z).im - Real.pi / 8) ∧
      upper 2 (-1) (-1 + c * I) - Real.pi / 4 + ((action 1 2 0 z).im - Real.pi / 8) < 0 := by
  have k1 := mirror_rate hp p1 p2 hz x1 x2
  obtain ⟨c0, c1, -⟩ := saddle_neg_one hp p1 p2 hc
  have k2 := saddle_rate hp p1 (by linarith) c1 hc
  constructor <;> linarith [k1.1, k1.2, k2.1, k2.2]

end Complex.StateAxis
