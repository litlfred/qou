/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.NonzeroGermOne

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `NonzeroGerm.frequently`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `NonzeroGerm.frequently`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- A nonvanishing germ is nonzero at points arbitrarily close by. -/
theorem NonzeroGerm.frequently {h : E → ℂ} {p : E} (hh : NonzeroGerm h p) : ∃ᶠ x in 𝓝 p, h x ≠ 0 := fun h0 => hh.2 (h0.mono fun _ => not_not.1)

end MeroRing
