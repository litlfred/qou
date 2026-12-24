import QOU.Core.HyperbolicVolume.BorromeanCompare
import QOU.Core.MobiusDivisionRing

/-!
# The holonomy of the two octahedra and the colouring of the Borromean rings

`borromeanHolonomy` is the representation of the Borromean group in `SL₂(ℤ[i])` from the gluing of two
ideal octahedra. This module writes it in the form that `exists_intertwine` compares with the
representation from the colouring of the strands (`borHol_of`). So the second one is injective if the
first is (`rho_injective`).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo MathlibExt.LinkVolumeClass QOU.Core.BorromeanGluing QOU.Core.MobiusDivisionRing

/-- `SL₂(ℤ[i])` in the form `SLtwo`. -/
def ofSLGauss : SLGauss →* SLtwo GaussianInt where
  toFun M := mkSL (M 0 0) (M 0 1) (M 1 0) (M 1 1) (sl_det M)
  map_one' := ext4 (by decide)
  map_mul' A B := by
    obtain ⟨h0, h1, h2, h3⟩ := sl_mul_entries A B
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mkSL, ent_mul, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE, e10_ofE,
        e11_ofE, h0, h1, h2, h3]

theorem ofSLGauss_injective : Function.Injective ofSLGauss := by
  intro A B h
  have h' := congrArg ent h
  simp only [ofSLGauss, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL] at h'
  refine Subtype.ext (funext fun i => funext fun j => ?_)
  fin_cases i <;> fin_cases j
  · exact congrArg e00 h'
  · exact congrArg e01 h'
  · exact congrArg e10 h'
  · exact congrArg e11 h'

/-- The holonomy of the two octahedra, in the form `SLtwo`. -/
def borHol : BorromeanGroup →* SLtwo GaussianInt := ofSLGauss.comp borromeanHolonomy

/-- The holonomy sends the generators to the three meridians. -/
theorem borHol_of (i : Fin 3) : borHol (PresentedGroup.of i) = octMeridian i := by
  show ofSLGauss (borromeanHolonomy (PresentedGroup.of i)) = _
  rw [show borromeanHolonomy (PresentedGroup.of i) = ![bA, bB, bC] i from PresentedGroup.toGroup.of _]
  fin_cases i <;> exact ext4 (by decide +kernel)

/-- **The colouring representation is injective** if the holonomy of the two octahedra is. -/
theorem rho_injective (hinj : Function.Injective borromeanHolonomy)
    {ρ : LinkGroup 2 borWord →* SLtwo GaussianInt} (hx : ∀ k, ρ (x 2 borWord k) = par (borVec k)) :
    Function.Injective ρ :=
  injective_of_holonomy borHol_of (ofSLGauss_injective.comp hinj) hx

end QOU.HyperbolicVolume
