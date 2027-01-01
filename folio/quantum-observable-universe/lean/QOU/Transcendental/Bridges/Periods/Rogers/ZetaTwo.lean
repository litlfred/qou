import QOU.Core.DilogAtlas
import QOU.Transcendental.Bridges.Periods.Zeta
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The rational tower `2ζ(2)` tends to `π²/3`

The stages `twoZetaTwo n` of `QOU.Core.DilogAtlas` tend to `π²/3`, by Euler's value `ζ(2) = π²/6`.

Archimedean step: T2 tendsto_twoZetaTwo

-- Ref: [euler1740] Euler, De summis serierum reciprocarum, Comm. Acad. Sci. Petrop. 7 (1740) 123-134.
-/

namespace QOU.Transcendental.Bridges.Periods.Rogers

open QOU.Core.DilogAtlas QOU.Core.PolylogStep
open QOU.Transcendental.Realisation.CutRealisation Filter

/-- **The stages `twoZetaTwo n` tend to `π²/3`.** -/
theorem tendsto_twoZetaTwo :
    Tendsto (fun n => (twoZetaTwo n : ℝ)) atTop (nhds (Real.pi ^ 2 / 3)) := by
  have h : value (zetaStep 2 le_rfl) = Real.pi ^ 2 / 6 := by
    have h2 := Zeta.riemannZeta_eq_value 2 le_rfl
    rw [Nat.cast_ofNat, riemannZeta_two] at h2
    exact_mod_cast h2.symm
  have ht := (tendsto_realise (zetaStep 2 le_rfl)).const_mul 2
  rw [h, show 2 * (Real.pi ^ 2 / 6) = Real.pi ^ 2 / 3 by ring] at ht
  refine ht.congr fun n => ?_
  rw [twoZetaTwo]
  push_cast
  rfl

end QOU.Transcendental.Bridges.Periods.Rogers
