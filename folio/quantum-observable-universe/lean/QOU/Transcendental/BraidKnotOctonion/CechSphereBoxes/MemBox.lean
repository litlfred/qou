import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.BoxFormsNonempty

/-!
# `CechSphereBoxes`, step 7 of 19: `mem_box`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mem_box
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- The box `a < u₀ < b`, `c < u₁ < d` in hemisphere `i`. -/
noncomputable def box (i : Fin 4) (a b c d : ℝ) : Opens S2 :=
  lcOpen (boxForms i a b c d) (boxForms_finite i a b c d)

theorem mem_box {i : Fin 4} {a b c d : ℝ} {p : S2} :
    p ∈ box i a b c d ↔ a * tfun i p.1 < p.1 0 ∧ p.1 0 < b * tfun i p.1 ∧
      c * tfun i p.1 < p.1 1 ∧ p.1 1 < d * tfun i p.1 := by
  simp only [box, mem_lcOpen, boxForms, Set.forall_mem_insert, Set.mem_singleton_iff,
    forall_eq, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply, smul_eq_mul,
    sub_pos]
  exact Iff.rfl

end CentralExtension.Cech
