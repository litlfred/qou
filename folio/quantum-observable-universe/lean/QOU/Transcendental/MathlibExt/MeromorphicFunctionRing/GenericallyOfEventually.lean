/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyMono

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `generically_of_eventually`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `generically_of_eventually`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem generically_of_eventually {p : E} {P : E → Prop} (h : ∀ᶠ x in 𝓝 p, P x) : Generically p P := ⟨_, nonzeroGerm_one p, h.mono fun _ a _ => a⟩

end MeroRing
