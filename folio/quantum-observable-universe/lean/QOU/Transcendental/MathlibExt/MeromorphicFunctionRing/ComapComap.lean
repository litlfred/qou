/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.ComapMeroMk

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `comap_comap`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `comap_comap`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem comap_comap {ψ : E' → E''} {φ : E → E'} {U : Set E} {U' : Set E'} {U'' : Set E''} (hψ : GoodMapOn ψ U' U'') (hφ : GoodMapOn φ U U')
    (a : Mero U'') : comap hφ (comap hψ a) = comap (hψ.comp hφ) a := by
  obtain ⟨f, _, rfl⟩ := exists_rep a; rfl

end MeroRing
