import QOU.Transcendental.Representations.SU2Irreducibles.Coeff

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `coeff_mem`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `coeff_mem`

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

lemma coeff_mem (n l v) : h.coeff n l v ∈ h.coeffs := Submodule.subset_span ⟨n, l, v, rfl⟩

end IsSU2

end QOU.SU2
