/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.EventuallyNonzeroGerm

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `nonzeroGerm_one`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `nonzeroGerm_one`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem nonzeroGerm_one (p : E) : NonzeroGerm (fun _ => (1 : ℂ)) p := ⟨analyticAt_const, fun h => one_ne_zero h.self_of_nhds⟩

end MeroRing
