/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GenericallyAnd

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `Generically.mono`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `Generically.mono`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem Generically.mono {p : E} {P Q : E → Prop} (hP : Generically p P) (h : ∀ x, P x → Q x) : Generically p Q := by
  obtain ⟨k, hk, h1⟩ := hP; exact ⟨k, hk, h1.mono fun x a b => h x (a b)⟩

end MeroRing
