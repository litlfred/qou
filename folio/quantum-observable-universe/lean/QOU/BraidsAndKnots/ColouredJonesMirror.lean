import MathlibExt.KashaevJones.JonesMirror
import QOU.BraidsAndKnots.ColouredJonesConnectedSum
import QOU.BraidsAndKnots.GenBraid.AmphichiralLinks

/-!
# The coloured Jones polynomials of the mirror image of a link

* `colouredJonesR3_mirror`: for every link in `ℝ³`, the coloured Jones polynomial of the mirror image at `r` is the one of the link at `r⁻¹`, in every dimension and
  over every commutative ring.
* `map_colouredJonesR3`: a ring homomorphism takes the value at `r` to the value at the image of `r`.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier.KashaevJones

open _root_.MathlibExt.KashaevJones QOU.LinkCarrier QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid

variable {R : Type*} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ)

/-- **The coloured Jones polynomials of the mirror image of a link.** -/
theorem colouredJonesR3_mirror {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k) (hL' : 0 < (L.map refl₃).k) :
    colouredJonesR3 N r ⟨⟦L.map refl₃⟧, hL'⟩ = colouredJonesR3 N r⁻¹ ⟨⟦L⟧, hL⟩ := by
  obtain ⟨⟨n, b⟩, hb⟩ := alexanderTheorem_linkTypes ⟨⟦L⟧, hL⟩
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective b
  obtain ⟨M, rfl⟩ : ∃ M, FreeGroup.mk M = g := ⟨g.toWord, FreeGroup.mk_toWord⟩
  have e : DeltaEquiv L (closureLink (toBraidWord M)) :=
    Quotient.exact ((congrArg Subtype.val hb).symm.trans (braidLink_mk M))
  have h : DeltaEquiv (L.map refl₃) (closureLink (toBraidWord (M.map fun x => (x.1, !x.2)))) := by
    have h1 : toBraidWord (M.map fun x => (x.1, !x.2)) = mirrorWord (toBraidWord M) := by
      simp only [mirrorWord, toBraidWord, List.map_map]
      rfl
    rw [h1]
    exact Relation.EqvGen.trans _ _ _ (e.map refl₃) (closureLink_mirror _)
  rw [colouredJonesR3_of_closureLink N r hL' h, colouredJonesR3_of_closureLink N r⁻¹ hL e]
  let F := ((libraryEquiv n).toMonoidHom.comp (mirrorHom n)).comp (libraryEquiv n).symm.toMonoidHom
  refine Eq.trans ?_ (colouredJones_mirror N r F (fun i => ?_) (libraryEquiv n (ofWord M))).symm
  · refine congrArg (fun b => colouredJones N r ⟨n, b⟩) ?_
    change libraryEquiv n (ofWord _) = libraryEquiv n (mirrorHom n ((libraryEquiv n).symm (libraryEquiv n (ofWord M))))
    rw [MulEquiv.symm_apply_apply]
    exact congrArg _ (mirrorHom_mk M).symm
  · change libraryEquiv n (mirrorHom n ((libraryEquiv n).symm (QOU.MathlibExt.Braid.σ i))) = _
    rw [← libraryEquiv_σ, MulEquiv.symm_apply_apply, mirrorHom_σ, map_inv]

/-- **Change of the ring.** -/
theorem map_colouredJonesR3 {S : Type*} [CommRing S] (φ : R →+* S) (c : linkTypes.carrier) :
    φ (colouredJonesR3 N r c) = colouredJonesR3 N (Units.map φ.toMonoidHom r) c := by
  obtain ⟨a, rfl⟩ := alexanderTheorem_linkTypes c
  rw [colouredJonesR3_close, colouredJonesR3_close, map_colouredJones]

end QOU.LinkCarrier.KashaevJones
