import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.InteriorPoint

/-!
# The interior of a tetrahedron is an open subset of the glued space

Archimedean step: T3 isOpenEmbedding_openTile
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.Core.IdealGluingCombinatorics

/-- The interior of the tetrahedron. -/
abbrev OpenTile := {x : Fin 4 → ℝ // (∀ k, 0 < x k) ∧ ∑ k, x k = 1}

/-- The interior is an open subset of the glued space. -/
def openTile {n : ℕ} (G : Gluing n) (i : Fin n) : C(OpenTile, GluedSimplices G) where
  toFun x := Quot.mk _ (i, ⟨x.1, ⟨fun k => (x.2.1 k).le, x.2.2⟩, fun k h => by
    obtain ⟨j, hj⟩ := exists_ne k
    have h1 := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ {k, j}) fun m _ _ => (x.2.1 m).le
    rw [Finset.sum_pair hj.symm, x.2.2, h] at h1
    linarith [x.2.1 j]⟩)
  continuous_toFun := continuous_quot_mk.comp (continuous_const.prodMk (continuous_subtype_val.subtype_mk _))

/-- **The interior of a tetrahedron is open in the glued space.** -/
theorem isOpenEmbedding_openTile {n : ℕ} (G : Gluing n) (i : Fin n) : Topology.IsOpenEmbedding (openTile G i) := by
  refine .of_continuous_injective_isOpenMap (openTile G i).continuous (fun x y h => ?_) fun U hU => ?_
  · have := eq_of_mk_eq (b := (i, _)) (fun k => y.2.1 k) h
    exact Subtype.ext (congrArg (fun a : Fin n × IdealSimplex => a.2.1) this)
  · obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    refine isQuotientMap_quot_mk.isOpen_preimage.1 ?_
    have e : (Quot.mk _ : Fin n × IdealSimplex → GluedSimplices G) ⁻¹' (openTile G i '' (Subtype.val ⁻¹' V)) =
        {a | a.1 = i} ∩ ((⋂ k, {a | 0 < a.2.1 k}) ∩ {a | a.2.1 ∈ V}) := by
      ext a
      constructor
      · rintro ⟨x, hx, hxa⟩
        have := eq_of_mk_eq (b := (i, _)) (fun k => x.2.1 k) hxa.symm
        subst this
        exact ⟨rfl, mem_iInter.2 x.2.1, hx⟩
      · rintro ⟨rfl, h1, h2⟩
        exact ⟨⟨a.2.1, mem_iInter.1 h1, a.2.2.1.2⟩, h2, rfl⟩
    rw [e]
    have hc : Continuous fun a : Fin n × IdealSimplex => a.2.1 := continuous_subtype_val.comp continuous_snd
    exact ((isOpen_discrete {i}).preimage continuous_fst).inter
      ((isOpen_iInter_of_finite fun k => isOpen_lt continuous_const ((continuous_apply k).comp hc)).inter (hV.preimage hc))

end QOU.HyperbolicVolume.TopologicalGluing

end
