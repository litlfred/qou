/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.ExistsRep

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `goodMap_id`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `goodMap_id`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

/-- `φ` maps `U` to `U'`, and is analytic and open at the points of `U`. -/
def GoodMapOn (φ : E → E') (U : Set E) (U' : Set E') : Prop := ∀ p ∈ U, φ p ∈ U' ∧ GoodMap φ p

theorem goodMap_id (p : E) : GoodMap (fun x : E => x) p := ⟨analyticAt_id, by rw [Filter.map_id']⟩

end MeroRing
