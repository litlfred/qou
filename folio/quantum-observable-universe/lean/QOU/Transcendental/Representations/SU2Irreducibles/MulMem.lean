import QOU.Transcendental.Representations.SU2Irreducibles.CoeffMulMem

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `mul_mem`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `mul_mem`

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

lemma mul_mem {F F' : C(G, ℂ)} (hF : F ∈ h.coeffs) (hF' : F' ∈ h.coeffs) : F * F' ∈ h.coeffs := by
  induction hF using Submodule.span_induction with
  | mem F hF =>
    obtain ⟨m, l, v, rfl⟩ := hF
    induction hF' using Submodule.span_induction with
    | mem F' hF' => obtain ⟨n, l', v', rfl⟩ := hF'; exact h.coeff_mul_mem _ _ _ _ _ _
    | zero => rw [mul_zero]; exact zero_mem _
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha
  | zero => rw [zero_mul]; exact zero_mem _
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ ha

end IsSU2

end QOU.SU2
