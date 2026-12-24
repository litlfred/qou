import QOU.Transcendental.MathlibExt.CompactSurface.FunctionField
import QOU.MathlibExt.RiemannHurwitz.QuarticDifferentials

/-!
# Points of the surface and places of its function field

`mem_curvePoints_iff_ord`: the discrete valuations of the field of meromorphic functions that are
trivial on `ℂ` are the orders `ord x` at the points `x` of the surface.

Archimedean step: T3 mem_curvePoints_iff_ord
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- At every point of a function field there is a nonconstant function whose only pole is there. -/
theorem exists_one_pole_of_point {k E : Type*} [Field k] [IsAlgClosed k] [Field E] [Algebra k E]
    [Algebra (Polynomial k) E] [Algebra (RatFunc k) E] [IsScalarTower (Polynomial k) (RatFunc k) E]
    [IsScalarTower k (Polynomial k) E] [IsScalarTower k (RatFunc k) E]
    [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] {ν : E → ℤ}
    (hν : ν ∈ curvePoints k E) : ∃ f : E, f ∉ Set.range (algebraMap k E) ∧
      ∀ ν' ∈ curvePoints k E, ν' ≠ ν → 0 ≤ ν' f := by
  obtain ⟨p, rfl⟩ := mem_curvePoints_iff.1 hν
  have hk := closed_of_isAlgClosed' (k := k) (F := E)
  have h1 := finrank_L_pointDiv_large hk (placeDeg_eq_one (k := k) p) (2 * genus k E + 1) (by omega)
  have h2 : ¬ L k E (pointDiv k E p (2 * genus k E + 1)) ≤ Submodule.span k {1} := fun h => by
    have := (Submodule.finrank_mono h).trans (finrank_span_singleton one_ne_zero).le
    omega
  obtain ⟨f, hf, hf1⟩ := Set.not_subset.1 h2
  refine ⟨f, ?_, fun ν' hν' hne => ?_⟩
  · rintro ⟨c, rfl⟩
    refine hf1 (Submodule.mem_span_singleton.2 ⟨c, ?_⟩)
    rw [Algebra.smul_def, mul_one]
  · obtain ⟨q, rfl⟩ := mem_curvePoints_iff.1 hν'
    by_cases h0 : f = 0
    · rw [h0]; exact (pord_zero q).ge
    · exact ((mem_L_pointDiv h0).1 hf).2 q fun h => hne (by rw [h])

/-- **The points of the function field are the points of the surface.** -/
theorem mem_curvePoints_iff_ord {ν : Mero X → ℤ} :
    ν ∈ curvePoints ℂ (Mero X) ↔ ∃ x : X, ν = ord x := by
  refine ⟨fun h => ?_, fun ⟨x, hx⟩ => hx ▸ ord_mem x⟩
  obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X
  obtain ⟨f, hf, hp⟩ := exists_one_pole_of_point h
  by_contra hc
  push_neg at hc
  exact hf (const_of_ord_nonneg fun x => hp _ (ord_mem x) (hc x).symm)

variable (X) in
/-- The points of the surface as points of its function field. -/
noncomputable def pointEquiv : X ≃ curvePoints ℂ (Mero X) :=
  Equiv.ofBijective (fun x => ⟨ord x, ord_mem x⟩)
    ⟨fun _ _ h => ord_injective (congrArg Subtype.val h), fun ν => by
      obtain ⟨x, hx⟩ := mem_curvePoints_iff_ord.1 ν.2
      exact ⟨x, Subtype.ext hx.symm⟩⟩

end CompactSurface
