import QOU.Transcendental.BraidKnotOctonion.CechPLComplex
import Mathlib.Analysis.Convex.Contractible

/-!
# The open-star pieces of a realised simplicial complex are contractible or empty

For a finite simplicial complex with faces `F` realised as `CentralExtension.Cech.PL.PSpace F`,
the intersection of the open stars of a nonempty vertex set `S` is the piece `piece F S ∅`.
It is empty when `S` lies in no face (`CentralExtension.Cech.PL.inter_nonempty_iff`), and
otherwise star-convex about the barycentre of `S`
(`CentralExtension.Cech.PL.piece_starConvex`), hence contractible (`piece_hequiv`). So the open
stars of the vertices form a good cover of the realised complex.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SimplicialPieceContractible

open Set Topology CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

/-- **A nonempty intersection of open stars is contractible; otherwise it is empty.** -/
theorem piece_hequiv {S : Finset V} (hS : S.Nonempty) :
    (∃ f ∈ F, S ⊆ f) ∧ Nonempty (ContinuousMap.HomotopyEquiv (piece F S (∅ : Set (V → ℝ)))
      PUnit.{1}) ∨ (¬ ∃ f ∈ F, S ⊆ f) ∧ piece F S (∅ : Set (V → ℝ)) = ∅ := by
  by_cases h : ∃ f ∈ F, S ⊆ f
  · refine Or.inl ⟨h, ?_⟩
    obtain ⟨f, hf, hSf⟩ := h
    have hc : (QOU.Core.PL.unifW S : V → ℝ) ∈ pieceA F S (∅ : Set (V → ℝ)) :=
      ⟨unif_mem F hS hf hSf, fun _ hv => QOU.Core.PL.unifW_pos hv, fun _ h => h.elim⟩
    have hsc := piece_starConvex F hc fun _ hw => QOU.Core.PL.unifW_pos_mem hw
    haveI := hsc.contractibleSpace ⟨_, hc⟩
    obtain ⟨eU⟩ := ContractibleSpace.hequiv_unit (pieceA F S (∅ : Set (V → ℝ)))
    have hemb : IsEmbedding fun x : piece F S (∅ : Set (V → ℝ)) => (x : PSpace F).1 :=
      IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have hrange : range (fun x : piece F S (∅ : Set (V → ℝ)) => (x : PSpace F).1) =
        pieceA F S (∅ : Set (V → ℝ)) := by
      rw [← piece_image]
      ext p
      simp
    exact ⟨(hemb.toHomeomorph.trans (Homeomorph.setCongr hrange)).toHomotopyEquiv.trans eU⟩
  · exact Or.inr ⟨h, not_nonempty_iff_eq_empty.1 fun hn => h ((inter_nonempty_iff F hS).1 hn)⟩

end MathlibExt.SimplicialPieceContractible

end
