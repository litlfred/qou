import QOU.Transcendental.Representations.SU2Group

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`spinRep_continuous`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `spinRep_continuous`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- `V_{n/2}` is a continuous representation. -/
theorem spinRep_continuous (n : ℕ) (v : Fin (n + 1) → ℂ) : Continuous fun u => spinRep n u v :=
  isSU2.cont_repV n v

end QOU.SU2
