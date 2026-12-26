/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.NonzeroGermComp

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `Generically.comp`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `Generically.comp`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem Generically.comp {P : E' → Prop} {φ : E → E'} {p : E} (hP : Generically (φ p) P) (hφ : GoodMap φ p) : Generically p fun x => P (φ x) := by
  obtain ⟨h, hh, h1⟩ := hP
  exact ⟨_, hh.comp hφ, hφ.1.continuousAt.eventually h1⟩

end MeroRing
