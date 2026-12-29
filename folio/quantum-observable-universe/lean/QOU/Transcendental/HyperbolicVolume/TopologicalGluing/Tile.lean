import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs
import QOU.Transcendental.MathlibExt.PuncturedLebesgue

/-!
# The tetrahedra of a glued space as punctured simplices

The tetrahedron `i` of a gluing is the map `Δ³ → Option M` that is not defined at the four vertices. Let `A` contain the
points of `M` near the ideal vertices. Then small simplices in the tetrahedron are defined and continuous or lie in `A`.

Archimedean step: T3 loc_tile
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set Topology QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.LabelledSubdivision MathlibExt.PuncturedChains

/-- A point of `Δ³` that is no vertex, as a point of the ideal tetrahedron. -/
def toIdeal (t : Δ 3) (h : ∀ k, (t.1 k : ℝ) ≠ 1) : IdealSimplex :=
  ⟨fun k => (t.1 k : ℝ), ⟨fun k => (t.1 k).2, by
    have := congrArg NNReal.toReal (sum_coord t)
    rwa [NNReal.coe_sum, NNReal.coe_one] at this⟩, h⟩

/-- The tetrahedron `i`, not defined at the vertices. -/
def tile {n : ℕ} (G : Gluing n) (i : Fin n) : (lab (Option (GluedSimplices G))).S 3 := fun t : Δ 3 =>
  if h : ∀ k, (t.1 k : ℝ) ≠ 1 then some (Quot.mk _ (i, toIdeal t h)) else none

/-- **Small simplices in a tetrahedron are defined and continuous or near an ideal vertex.** -/
theorem loc_tile {n : ℕ} {G : Gluing n} {A : Set (GluedSimplices G)} {e : ℝ} (he : 0 < e)
    (hA : ∀ i v (x : IdealSimplex), 1 - e < x.1 v → (Quot.mk _ (i, x) : GluedSimplices G) ∈ A) (i : Fin n) :
    (loc (near A)).P (tile G i) := by
  have hc : ∀ k, Continuous fun s : Δ 3 => ((s.1 k : NNReal) : ℝ) := fun k =>
    NNReal.continuous_coe.comp ((continuous_apply k).comp continuous_subtype_val)
  intro t
  by_cases h : ∀ k, (t.1 k : ℝ) ≠ 1
  · refine ⟨{s | ∀ k, (s.1 k : ℝ) ≠ 1}, ?_, fun a w hw => .inl ?_⟩
    · have : {s : Δ 3 | ∀ k, (s.1 k : ℝ) ≠ 1} = ⋂ k, {s | (s.1 k : ℝ) ≠ 1} := by ext; simp
      rw [this]
      exact (isOpen_iInter_of_finite fun k => isOpen_ne_fun (hc k) continuous_const).mem_nhds (mem_iInter.2 h)
    · have hw' : ∀ s, ∀ k, ((lin w s).1 k : ℝ) ≠ 1 := fun s => hw ⟨s, rfl⟩
      refine ⟨(⟨fun s => Quot.mk _ (i, toIdeal (lin w s) (hw' s)), ?_⟩ : C(Δ a, GluedSimplices G)), ?_⟩
      · refine continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk (continuous_pi fun k => ?_) _))
        exact (hc k).comp (linC w).continuous
      · funext s
        exact Eq.symm (show tile G i (lin w s) = some (Quot.mk _ (i, toIdeal (lin w s) (hw' s))) from dif_pos (hw' s))
  · push_neg at h
    obtain ⟨v, hv⟩ := h
    refine ⟨{s | 1 - e < (s.1 v : ℝ)}, (isOpen_lt continuous_const (hc v)).mem_nhds (by show 1 - e < _; rw [hv]; linarith),
      fun a w hw => .inr fun s m hm => ?_⟩
    by_cases h2 : ∀ k, ((lin w s).1 k : ℝ) ≠ 1
    · have h3 : some (Quot.mk _ (i, toIdeal (lin w s) h2)) = some m := (dif_pos h2).symm.trans hm
      rw [← Option.some_injective _ h3]
      exact hA i v _ (hw ⟨s, rfl⟩)
    · have h3 : none = some m := (dif_neg h2).symm.trans hm
      exact absurd h3 (by simp)

end QOU.HyperbolicVolume.TopologicalGluing

end
