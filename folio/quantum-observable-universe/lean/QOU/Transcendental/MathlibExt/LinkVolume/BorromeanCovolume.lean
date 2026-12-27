import BraidKnotOctonion.Topology.ClosedBraidGroup.VolumeGroup
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanVolume
import QOU.Transcendental.MathlibExt.LinkVolume.BorromeanExact

/-!
# The simplicial volume of the Borromean block is the covolume of the link

The fundamental group of the complement of the closure of `(σ₀ σ₁⁻¹)³` acts freely on `ℍ³` by a discrete
faithful representation, and `v₃` times the simplicial volume of the block is the volume of the
quotient.

**Why.** By Artin's theorem the fundamental group is the group of the holonomy of the two ideal
octahedra (`nonempty_fundamentalGroup_equiv_borromean`), which is faithful and free
(`borromeanHolonomyOver_injective_free`). Both volumes are `8 G`: the quotient by the tiling with eight
ideal tetrahedra (`quotientVolume_borromean`), and the simplicial volume by the theorem of Gromov and
Thurston (`borromean_linkVol`).

That the complement of the closed braid in the 3-sphere itself has a complete hyperbolic structure of the volume `8 G` is
`closedBraid_hyperbolic` (`QOU.Transcendental.BorromeanComplement.ClosedBraid`).

Archimedean step: T3 borromean_linkVol_eq_covolume
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open BraidKnotOctonion.ClosedBraidPlane HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure
  QOU.Core.QuaternionPoincare QOU.Core.BorromeanGluing QOU.Archimedean.KnotComplementPoincare
  QOU.Archimedean.HyperbolicManifoldVolume

open QOU.MathlibExt.PL.GeomBraid (closureLink)

/-- **The volume of the Borromean block is the covolume of the group of the link.** The fundamental
group of the complement of the closure of `(σ₀ σ₁⁻¹)³` has a faithful representation in `SL(2, ℂ)` that
acts freely on `ℍ³`, and the volume of the quotient is `v₃ = Cl₂(π/3)` times the simplicial volume. -/
theorem borromean_linkVol_eq_covolume
    (v : {v : Fin 3 → ℝ // v ∉ (closureLink (borromeanSignedWord.map ofLetter)).carrier}) :
    natWord borromeanSignedWord = borromean.w ∧
    ∃ φ : FundamentalGroup {v : Fin 3 → ℝ // v ∉ (closureLink (borromeanSignedWord.map ofLetter)).carrier} v
        →* SL2C, Function.Injective φ ∧
      (∀ g, g ≠ 1 → ∀ y ∈ upperHalf, poincareExt (φ g) y ≠ y) ∧
      quotientVolume φ.range =
        ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) * linkVol borromean) := by
  refine ⟨rfl, ?_⟩
  obtain ⟨e⟩ := nonempty_fundamentalGroup_equiv_borromean v
  obtain ⟨h1, -, h3⟩ := borromeanHolonomyOver_injective_free
  refine ⟨(borromeanHolonomyOver GaussianInt.toComplex).comp e.toMonoidHom, h1.comp e.injective,
    fun g hg y hy => dist_pos.1 (h3 (e g) (fun h => hg (e.injective (h.trans (map_one e).symm))) y hy), ?_⟩
  have hr : ((borromeanHolonomyOver GaussianInt.toComplex).comp e.toMonoidHom).range = borromeanGroup := by
    rw [MonoidHom.range_comp, MonoidHom.range_eq_top.2 e.surjective, borromeanGroup, MonoidHom.range_eq_map]
  rw [hr, quotientVolume_borromean, borromean_linkVol,
    ClausenFunctionMathlibFiller.Vol_Borromean_eq_eight_Catalan,
    mul_div_cancel₀ _ QOU.Knot.Cl_2_pi_div_three_pos.ne']

end MathlibExt.LinkVolume
