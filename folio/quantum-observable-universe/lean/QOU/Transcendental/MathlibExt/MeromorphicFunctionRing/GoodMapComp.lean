/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GoodMapOnId

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `GoodMap.comp`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `GoodMap.comp`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem GoodMap.comp {ψ : E' → E''} {φ : E → E'} {p : E} (hψ : GoodMap ψ (φ p)) (hφ : GoodMap φ p) : GoodMap (ψ ∘ φ) p :=
  ⟨hψ.1.comp hφ.1, hψ.2.trans (by rw [← Filter.map_map]; exact Filter.map_mono hφ.2)⟩

end MeroRing
