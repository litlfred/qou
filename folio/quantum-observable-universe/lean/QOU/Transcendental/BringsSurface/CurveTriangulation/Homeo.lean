import QOU.Transcendental.BringsSurface.CurveTriangulation.HomeoOfFibres

/-!
# Bring's curve is the triangulated surface

Archimedean step: T3 `IsModel.homeo`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **Bring's curve is the 24-vertex triangulation.** -/
theorem IsModel.homeo [CompactSpace X] [T2Space X] (h : IsModel E) : Nonempty (bring.Surf ≃ₜ X) := by
  obtain ⟨S⟩ := h.exists_symmetries
  obtain ⟨s, hs, hsT, hstd⟩ := h.exists_standard S
  have hsc : Continuous fun t : Tri => s t := continuousOn_iff_continuous_restrict.1 hs
  haveI : CompactSpace Tri := isCompact_iff_compactSpace.1 (isCompact_stdSimplex ℝ (Fin 3))
  let f : Fin 240 × Tri → bring.Surf := fun p => ⟨chamberPoint p.1 p.2, chamberPoint_mem p.1 p.2.2⟩
  let g : Fin 240 × Tri → X := fun p => S.curvePoint s p.1 p.2
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_prod_of_discrete_left.2 fun i => ?_) _
    have hi : Continuous (chamberPoint i) := by
      refine continuous_pi fun x => ?_
      unfold chamberPoint psi; fun_prop
    exact hi.comp continuous_subtype_val
  have hg : Continuous g := by
    refine continuous_prod_of_discrete_left.2 fun i => ?_
    refine ((h.continuous_symmetries S).1 (pm i)).comp ?_
    cases hi : sg i
    · simpa [hi] using hsc
    · simpa [hi, Function.comp_def] using (h.continuous_symmetries S).2.comp hsc
  refine homeo_of_fibres hf hg (fun x => ?_) (fun x => ?_) fun p q => ?_
  · obtain ⟨i, t, ht, he⟩ := exists_chamberPoint x
    exact ⟨(i, ⟨t, ht⟩), Subtype.ext he⟩
  · obtain ⟨i, t, ht, he⟩ := h.exists_curvePoint S hsT x
    exact ⟨(i, ⟨t, ht⟩), he⟩
  · rw [Subtype.ext_iff]
    exact (chamberPoint_eq_iff p.2.2 q.2.2).trans (h.curvePoint_eq_iff S hsT hstd p.2.2 q.2.2).symm

end QOU.Brings.CurveChambers
