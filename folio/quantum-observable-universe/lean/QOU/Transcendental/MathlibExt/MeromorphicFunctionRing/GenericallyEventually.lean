/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyFrequently

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `Generically.eventually`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `Generically.eventually`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem Generically.eventually {p : E} {P : E → Prop} (hP : Generically p P) : ∀ᶠ q in 𝓝 p, Generically q P := by
  obtain ⟨h, hh, h1⟩ := hP
  filter_upwards [eventually_nonzeroGerm hh, h1.eventually_nhds] with q a b using ⟨h, a, b⟩

end MeroRing
