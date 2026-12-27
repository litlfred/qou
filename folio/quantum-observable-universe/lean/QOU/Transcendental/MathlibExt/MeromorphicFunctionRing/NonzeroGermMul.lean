/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.NonzeroGermFrequently

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `NonzeroGerm.mul`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `NonzeroGerm.mul`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem NonzeroGerm.mul {h k : E → ℂ} {p : E} (hh : NonzeroGerm h p) (hk : NonzeroGerm k p) : NonzeroGerm (fun x => h x * k x) p := by
  refine ⟨hh.1.mul hk.1, fun h0 => ?_⟩
  obtain ⟨q, hq, hkq, h0q, haq⟩ := (hh.frequently.and_eventually ((eventually_nonzeroGerm hk).and (h0.eventually_nhds.and hh.1.eventually_analyticAt))).exists
  refine hkq.2 ?_
  filter_upwards [h0q, haq.continuousAt.eventually_ne hq] with x hx hx'
  exact (mul_eq_zero.1 hx).resolve_left hx'

end MeroRing
