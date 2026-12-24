import QOU.Transcendental.MathlibExt.SimplicialPieceContractible
import QOU.Transcendental.MathlibExt.SingularPoint
import QOU.Transcendental.MathlibExt.SingularOpenMayerVietoris
import MathlibExt.MayerVietorisFinite

/-!
# The open-star pieces of a realised simplicial complex have the homology of a point

For a finite simplicial complex with faces `F` realised as `CentralExtension.Cech.PL.PSpace F`,
the intersection of the open stars of a nonempty vertex set `S` is the piece
`piece F S ∅`. Over a commutative Artinian ring `k` its singular homology is that of a point
when `S` lies in a face (Euler characteristic `ℓ(k)`, the length of `k`), and `0` otherwise
(`piece_euler`), because the piece is then contractible and otherwise empty (`MathlibExt.SimplicialPieceContractible.piece_hequiv`).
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
theorem piece_euler [IsArtinianRing k] {S : Finset V} (hS : S.Nonempty) :
    FinLen (cpx k (piece F S (∅ : Set (V → ℝ)))) ∧ Bdd (cpx k (piece F S (∅ : Set (V → ℝ)))) 0 ∧
      ∀ M, χ (cpx k (piece F S (∅ : Set (V → ℝ)))) M =
        if ∃ f ∈ F, S ⊆ f then EulerCharExactSequence.len (k := k) k else 0 := by
  rcases MathlibExt.SimplicialPieceContractible.piece_hequiv F hS with ⟨h, ⟨e⟩⟩ | ⟨h, he⟩
  · rw [if_pos h]
    let c := chainHomotopyEquiv k e
    obtain ⟨fP, bP, hP⟩ := MathlibExt.SingularPoint.point k
    exact ⟨fP.of_homotopyEquiv c.symm, bP.of_homotopyEquiv c.symm, fun M => by
      rw [eulerChar_eq c, eulerChar_stable bP (Nat.zero_le M), hP]⟩
  · rw [if_neg h, he]
    exact MathlibExt.MayerVietorisFinite.empty (k := k) (Y := singular (∅ : Set (PSpace F)))
      fun n => ⟨fun (σ : C(Δ n, (∅ : Set (PSpace F)))) => (σ (vert n 0)).2⟩

end MathlibExt.SimplicialPieceEuler

end
