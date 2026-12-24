/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GoodMapId

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `goodMapOn_id`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `goodMapOn_id`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem goodMapOn_id {U U' : Set E} (h : U ⊆ U') : GoodMapOn (fun x => x) U U' := fun p hp => ⟨h hp, goodMap_id p⟩

end MeroRing
