import QOU.Transcendental.MathlibExt.FibreEulerTriangulated
import MathlibExt.OpenInduction

/-!
# A linearly triangulated space has open induction

**Why.** The space is compact, so an open cover has a Lebesgue number. Repeated subdivision of edges
gives a triangulation whose open vertex stars are smaller than it, so each star lies in a member of
the cover. The nonempty intersections of the stars are contractible, and
`MathlibExt.OpenInduction.of_refinement` applies.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **A linearly triangulated space has open induction.** -/
theorem openInduction_gtri {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : GTri Ω) : OpenInduction Ω := by
  refine OpenInduction.of_refinement fun U hU => ?_
  letI : CompactSpace Ω := S₀.T.H.compactSpace
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ (fun x => (hU x).1)
    fun x _ => mem_iUnion.2 ⟨x, (hU x).2⟩
  obtain ⟨S, hB, -⟩ := S₀.exists_fine (G := Unit) (gtriBound S₀) (gtri_bounded S₀)
    (reach_self_gtri S₀ Unit) (show 0 < (δ / 4) ^ 2 by positivity)
  let H := S.T.H
  let P : Finset S.T.V → Set Ω := fun T => H.symm ⁻¹' piece S.T.F T ∅
  refine ⟨{A | ∃ T : Finset S.T.V, T.Nonempty ∧ A = P T}, ?_, ?_, ?_, Fintype.card S.T.V,
    fun i => P {(Fintype.equivFin S.T.V).symm i}, fun i => ⟨_, Finset.singleton_nonempty _, rfl⟩, ?_⟩
  · rintro W ⟨T, -, rfl⟩
    have : piece S.T.F T (∅ : Set (S.T.V → ℝ)) = ⋂ v ∈ T, {x : PSpace S.T.F | 0 < x.1 v} := by
      ext x
      simp [piece]
    refine IsOpen.preimage H.symm.continuous ?_
    rw [this]
    exact isOpen_biInter_finset fun v _ =>
      isOpen_lt continuous_const ((continuous_apply v).comp continuous_subtype_val)
  · rintro W ⟨T, hT, rfl⟩ W' ⟨T', -, rfl⟩
    refine ⟨T ∪ T', hT.mono Finset.subset_union_left, ?_⟩
    simp only [P]
    rw [← preimage_inter, piece_inter, union_empty]
  · rintro W ⟨T, hT, rfl⟩
    rcases MathlibExt.SimplicialPieceContractible.piece_hequiv S.T.F hT with ⟨-, ⟨c⟩⟩ | ⟨-, h0⟩
    · have hPT : P T = H '' piece S.T.F T ∅ := (H.image_eq_preimage_symm _).symm
      obtain ⟨v, hv⟩ := hT
      let y : Ω := H (c.invFun PUnit.unit : PSpace S.T.F)
      have hy : y ∈ (S.T.fam v : Set Ω) := by
        have h1 : y ∈ P T := by
          show H.symm (H (c.invFun PUnit.unit : PSpace S.T.F)) ∈ piece S.T.F T ∅
          rw [Homeomorph.symm_apply_apply]
          exact (c.invFun PUnit.unit).2
        exact h1.1 v hv
      obtain ⟨x, hx⟩ := hleb y (mem_univ y)
      refine Or.inr ⟨(((Homeomorph.setCongr hPT).trans
        (H.image (piece S.T.F T ∅)).symm).toHomotopyEquiv.trans c).contractibleSpace, x,
        fun q hq => hx ?_⟩
      rw [Metric.mem_ball]
      exact S.dist_lt_of_mem_fam (by positivity) hB (by linarith) (hq.1 v hv) hy
    · exact Or.inl (by simp only [P, h0, preimage_empty])
  · refine eq_univ_of_forall fun q => ?_
    obtain ⟨v, hv⟩ := stars_cover S.T.F (H.symm q)
    exact mem_iUnion.2 ⟨Fintype.equivFin S.T.V v, by simpa [P, piece, PL.star] using hv⟩

end MathlibExt.FibreEulerTower

end
