/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyOfEventually

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `Generically.frequently`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `Generically.frequently`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- A generic property holds at points arbitrarily close by. -/
theorem Generically.frequently {p : E} {P : E → Prop} (hP : Generically p P) : ∃ᶠ x in 𝓝 p, P x := by
  obtain ⟨h, hh, h1⟩ := hP
  exact (hh.frequently.and_eventually h1).mono fun x a => a.2 a.1

end MeroRing
