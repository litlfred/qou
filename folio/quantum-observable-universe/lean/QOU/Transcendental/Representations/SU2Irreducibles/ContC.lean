import QOU.Transcendental.Representations.SU2Irreducibles.Defs

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `cont_c`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `cont_c`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

lemma cont_c : Continuous fun x => (q x).c := by
  have : (fun x => (q x).c) = fun x => -star (q x).b := funext fun x => (h.mem x).2
  rw [this]; exact (continuous_star.comp h.cont_b).neg

end IsSU2

end QOU.SU2
