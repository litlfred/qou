/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyComp

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `MeroAt.comp`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `MeroAt.comp`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem MeroAt.comp {f : E' → ℂ} {φ : E → E'} {p : E} (hf : MeroAt f (φ p)) (hφ : GoodMap φ p) : MeroAt (f ∘ φ) p := by
  obtain ⟨a, h, ha, hh, h1⟩ := hf
  exact ⟨_, _, ha.comp hφ.1, hh.comp hφ, hφ.1.continuousAt.eventually h1⟩

end MeroRing
