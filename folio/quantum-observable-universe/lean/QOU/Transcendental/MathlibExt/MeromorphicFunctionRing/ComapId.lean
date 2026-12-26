/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.MeromorphicFunctionRing.ComapCongr

set_option autoImplicit false

/-!
# The ring of meromorphic functions on a set: `comap_id`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (c).

Archimedean step: T3 `comap_id`
-/

open Filter Topology

namespace MeroRing

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E'']
  [NormedSpace ℂ E'']

theorem comap_id {U : Set E} (a : Mero U) : comap (goodMapOn_id subset_rfl) a = a := by
  obtain ⟨f, _, rfl⟩ := exists_rep a; rfl

end MeroRing
