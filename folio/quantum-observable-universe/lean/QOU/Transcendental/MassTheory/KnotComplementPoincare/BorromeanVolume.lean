import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanConditions
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.OfGluing
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.BlochWignerLobExp

/-!
# The volume of the Borromean rings is `8 G`

The image `Γ ⊂ SL(2, ℂ)` of the Borromean group under its holonomy over `ℤ[i]` has an ideal
tiling by eight tetrahedra of shape `i`, so the hyperbolic volume of `ℍ³/Γ` is `8 D(i) = 8 G`,
with `G` Catalan's constant.

`Γ` is the image of the group with one generator per strand and the relations `β(xᵢ) = xᵢ` of
the braid `β = (σ₀σ₁⁻¹)³`. This is the group of the complement of the closed braid
(`BraidKnotOctonion.ClosedBraidPlane.nonempty_fundamentalGroup_equiv_borromean`), and the holonomy is
injective (`borromeanHolonomyOver_injective_free`).

Archimedean step: T3 quotientVolume_borromean
Ref: [thurston1978] Ch. 6
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.BorromeanGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.ThurstonVolumeAdditivity
open _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- **The image of the Borromean group in `SL(2, ℂ)`.** -/
noncomputable def borromeanGroup : Subgroup SL2C :=
  (borromeanHolonomyOver GaussianInt.toComplex).range

/-- **The ideal tiling of the Borromean group by eight tetrahedra of shape `i`.** -/
noncomputable def borromeanTiling : IdealTiling borromeanGroup (Fin 8) :=
  IdealTiling.ofGluing DBor DBor_conditions (bPairGroupOver GaussianInt.toComplex)
    (fun _ => Complex.I) (fun _ => by simp) (fun _ => tetAngles_I.1) (fun _ => tetAngles_I.2.1)
    (fun _ => tetAngles_I.2.2)

instance : Countable borromeanGroup := by
  haveI : Countable (FreeGroup (Fin 3)) :=
    Function.Surjective.countable (f := FreeGroup.mk) Quot.mk_surjective
  haveI : Countable BorromeanGroup := Quotient.countable
  exact (Set.countable_range (borromeanHolonomyOver GaussianInt.toComplex)).to_subtype

/-- **`Vol(ℍ³/Γ) = 8 G`** for the Borromean rings. -/
theorem quotientVolume_borromean :
    quotientVolume borromeanGroup = ENNReal.ofReal ClausenFunctionMathlibFiller.Vol_Borromean := by
  have hD : BlochWigner_lob Complex.I = ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 2) := by
    have h := QOU.Knot.Kummer.blochWigner_lob_exp (θ := Real.pi / 2) (by positivity)
      (by linarith [Real.pi_pos])
    rwa [show Complex.exp (((Real.pi / 2 : ℝ) : ℂ) * Complex.I) = Complex.I by
      push_cast; exact Complex.exp_pi_div_two_mul_I] at h
  rw [quotientVolume_eq_sum_D _ borromeanTiling, ClausenFunctionMathlibFiller.Vol_Borromean, ← hD]
  simp [borromeanTiling, IdealTiling.ofGluing]

end QOU.Archimedean.KnotComplementPoincare
