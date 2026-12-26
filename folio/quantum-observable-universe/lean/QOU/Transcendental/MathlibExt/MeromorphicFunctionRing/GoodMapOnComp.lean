/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.GoodMapComp

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `GoodMapOn.comp`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `GoodMapOn.comp`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem GoodMapOn.comp {ψ : E' → E''} {φ : E → E'} {U : Set E} {U' : Set E'} {U'' : Set E''} (hψ : GoodMapOn ψ U' U'') (hφ : GoodMapOn φ U U') :
    GoodMapOn (ψ ∘ φ) U U'' := fun p hp => ⟨(hψ _ (hφ p hp).1).1, (hψ _ (hφ p hp).1).2.comp (hφ p hp).2⟩

end MeroRing
