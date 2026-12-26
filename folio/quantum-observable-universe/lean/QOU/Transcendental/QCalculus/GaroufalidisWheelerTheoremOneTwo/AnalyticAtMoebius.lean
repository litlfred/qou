/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing
import MathlibExt.TwistedCocycle
import MathlibExt.EndMap
import QOU.Core.GaroufalidisWheeler.CutDomains

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2 (c), the action of `SL(2, ℤ)`: `analyticAt_moebius`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `analyticAt_moebius`
-/

open Filter Topology MatrixGroups Module.End

open QOU.QCalculus.GaroufalidisWheelerSlash (jfac nfac actT jfac_mul actT_mul)

namespace MeroRing

theorem analyticAt_moebius (γ : SL(2, ℤ)) {p : ℂ × ℂ} (h : jfac γ p.2 ≠ 0) : AnalyticAt ℂ (moebius γ) p := by
  have hj : AnalyticAt ℂ (fun p : ℂ × ℂ => jfac γ p.2) p := (analyticAt_const.mul analyticAt_snd).add analyticAt_const
  exact (analyticAt_fst.div hj h).prod (((analyticAt_const.mul analyticAt_snd).add analyticAt_const).div hj h)

end MeroRing
