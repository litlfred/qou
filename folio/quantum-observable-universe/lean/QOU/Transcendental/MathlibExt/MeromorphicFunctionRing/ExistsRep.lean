/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.MeroMkEqMeroMk

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `exists_rep`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `exists_rep`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem exists_rep {U : Set E} (a : Mero U) : ∃ f hf, a = meroMk f hf := by
  obtain ⟨⟨f, hf⟩, rfl⟩ := Ideal.Quotient.mk_surjective a; exact ⟨f, hf, rfl⟩

end MeroRing
