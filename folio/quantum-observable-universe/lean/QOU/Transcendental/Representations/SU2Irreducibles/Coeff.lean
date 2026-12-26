import QOU.Transcendental.Representations.SU2Irreducibles.ContRepV

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: definitions

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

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

/-- The matrix coefficient `x ↦ λ(x v)` of `V(n)`. -/
noncomputable def coeff (n : ℕ) (l : Module.Dual ℂ (Fin (n + 1) → ℂ)) (v : Fin (n + 1) → ℂ) : C(G, ℂ) :=
  ⟨fun x => l (repV n (q x) v), l.continuous_of_finiteDimensional.comp (h.cont_repV n v)⟩

/-- The span of the matrix coefficients of all `V(n)`. -/
noncomputable def coeffs : Submodule ℂ C(G, ℂ) :=
  Submodule.span ℂ {F | ∃ n l v, F = h.coeff n l v}

end IsSU2

end QOU.SU2
