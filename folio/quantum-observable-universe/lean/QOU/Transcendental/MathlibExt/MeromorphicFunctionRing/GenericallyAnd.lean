/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.NonzeroGermMul

set_option autoImplicit false

/-!
# Germs of meromorphic functions: `Generically.and`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `Generically.and`
-/

open Filter Topology

namespace MeroRing

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E']

theorem Generically.and {p : E} {P Q : E → Prop} (hP : Generically p P) (hQ : Generically p Q) : Generically p fun x => P x ∧ Q x := by
  obtain ⟨h, hh, h1⟩ := hP; obtain ⟨k, hk, h2⟩ := hQ
  refine ⟨_, hh.mul hk, ?_⟩
  filter_upwards [h1, h2] with x a b c
  exact ⟨a (left_ne_zero_of_mul c), b (right_ne_zero_of_mul c)⟩

end MeroRing
