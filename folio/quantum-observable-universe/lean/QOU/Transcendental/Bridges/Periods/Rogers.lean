import QOU.Core.DilogAtlas
import QOU.Transcendental.Bridges.Periods.Polylog
import QOU.Transcendental.Bridges.Periods.Log
import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection

/-!
# The rational Rogers tower tends to the Rogers dilogarithm

For rational `0 < x < 1` the stages `twoL x n` of `QOU.Core.DilogAtlas` tend to `2 L(x)`, where
`L(x) = Li₂(x) + ½ log x · log (1 − x)` is the real Rogers dilogarithm.

Archimedean step: T2 tendsto_twoL

-- Ref: [zagier2007] Zagier, The dilogarithm function, Frontiers in Number Theory, Physics, and Geometry II (2007) 3-65, Ch. II §1.
-/

namespace QOU.Transcendental.Bridges.Periods.Rogers

open QOU.Core.DilogAtlas QOU.Core.PolylogStep QOU.Core.OddPowerStep
open QOU.Transcendental.Realisation.CutRealisation FiveTwoRogersReflection Filter

/-- **The stages `twoL x n` tend to `2 L(x)`.** -/
theorem tendsto_twoL {x : ℚ} (h0 : 0 < x) (h1 : x < 1) :
    Tendsto (fun n => (twoL x n : ℝ)) atTop (nhds (2 * rogersL x)) := by
  have hx : |x| ≤ 1 := abs_le.mpr ⟨by linarith, h1.le⟩
  have h1' : 0 < 1 - x := by linarith
  have hl := tendsto_realise (liTwoStep x hx)
  have ha := tendsto_realise (logStep x h0)
  have hb := tendsto_realise (logStep (1 - x) h1')
  rw [← Polylog.LiTwo_eq_value] at hl
  rw [← Log.log_eq_value] at ha hb
  have h := (hl.const_mul 2).add (ha.mul hb)
  have e : 2 * rogersL (x : ℝ) =
      2 * QPochhammer.LiTwo x + Real.log x * Real.log ((1 - x : ℚ) : ℝ) := by
    rw [rogersL]; push_cast; ring
  rw [e]
  refine h.congr fun n => ?_
  rw [twoL, dite_eq_left ⟨h0, h1⟩]
  push_cast
  rfl

end QOU.Transcendental.Bridges.Periods.Rogers
