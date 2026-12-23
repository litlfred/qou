import QOU.Transcendental.BraidKnotOctonion.CechPLComplex
import QOU.Transcendental.MathlibExt.SingularPoint
import QOU.Transcendental.MathlibExt.SingularOpenMayerVietoris
import MathlibExt.MayerVietorisFinite
import Mathlib.Analysis.Convex.Contractible

/-!
# The open-star pieces of a realised simplicial complex have the homology of a point

For a finite simplicial complex with faces `F` realised as `CentralExtension.Cech.PL.PSpace F`,
the intersection of the open stars of a nonempty vertex set `S` is the piece
`piece F S ∅`. Over a field (a ring simple as a module over itself) its singular homology is that
of a point when `S` lies in a face, and `0` otherwise (`piece_euler`): the piece is then
star-convex about the barycentre of `S` (`CentralExtension.Cech.PL.piece_starConvex`), hence
contractible, and otherwise empty (`CentralExtension.Cech.PL.inter_nonempty_iff`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SimplicialPieceEuler

open Set Topology CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.LinearSimplices

variable (k : Type) [CommRing k] {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **The piece of a nonempty vertex set has the homology of a point if the set lies in a face,
and is empty otherwise.** -/
theorem piece_euler [IsSimpleModule k k] {S : Finset V} (hS : S.Nonempty) :
    FinLen (cpx k (piece F S (∅ : Set (V → ℝ)))) ∧ Bdd (cpx k (piece F S (∅ : Set (V → ℝ)))) 0 ∧
      ∀ M, χ (cpx k (piece F S (∅ : Set (V → ℝ)))) M = if ∃ f ∈ F, S ⊆ f then 1 else 0 := by
  by_cases h : ∃ f ∈ F, S ⊆ f
  · rw [if_pos h]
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
    let e := (hemb.toHomeomorph.trans (Homeomorph.setCongr hrange)).toHomotopyEquiv.trans eU
    let c := chainHomotopyEquiv k e
    obtain ⟨fP, bP, hP⟩ := MathlibExt.SingularPoint.point k
    exact ⟨fP.of_homotopyEquiv c.symm, bP.of_homotopyEquiv c.symm, fun M => by
      rw [eulerChar_eq c, eulerChar_stable bP (Nat.zero_le M), hP]⟩
  · rw [if_neg h]
    have he : piece F S (∅ : Set (V → ℝ)) = ∅ :=
      not_nonempty_iff_eq_empty.1 fun hn => h ((inter_nonempty_iff F hS).1 hn)
    rw [he]
    exact MathlibExt.MayerVietorisFinite.empty (k := k) (Y := singular (∅ : Set (PSpace F)))
      fun n => ⟨fun (σ : C(Δ n, (∅ : Set (PSpace F)))) => (σ (vert n 0)).2⟩

end MathlibExt.SimplicialPieceEuler

end
