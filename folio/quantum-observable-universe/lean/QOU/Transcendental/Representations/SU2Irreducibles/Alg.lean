import QOU.Transcendental.Representations.SU2Irreducibles.MulMem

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

/-- The algebra of matrix coefficients. -/
noncomputable def alg : Subalgebra ℂ C(G, ℂ) :=
  h.coeffs.toSubalgebra (by
    have : (1 : C(G, ℂ)) = h.coeff 0 (LinearMap.proj 0) (vn ℂ 0 0) := by
      ext x
      change (1 : ℂ) = repV 0 (q x) (vn ℂ 0 0) 0
      rw [repV_vn_zero]; simp
    rw [this]; exact h.coeff_mem _ _ _) fun _ _ => h.mul_mem

/-- The entry `a`, as a continuous function. -/
def fa : C(G, ℂ) := ⟨fun x => (q x).a, h.cont_a⟩

/-- The entry `b`, as a continuous function. -/
def fb : C(G, ℂ) := ⟨fun x => (q x).b, h.cont_b⟩

end IsSU2

end QOU.SU2
