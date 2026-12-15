import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Trace
import QOU.StandardModel.BurauTwoBlockEnd
import QOU.MassTheory.BraidThreeSL2ZKernel

/-!
# Coordinate bridge for the `[2, 1]` Burau block

This is the thin coordinate file of the `[2, 1]` block. Everything that needs a basis-indexed
matrix is kept here, and the structural argument (`GaugeHeckeBraidThreeFaithful`) uses only
the endomorphisms of `BurauTwoBlockEnd`.

* `burauEnd_i_eq_twisted`: at `q = i` in `ℤ[i]`, the block sends a braid `g` to
  `i^{e(g)}` times the integer Burau matrix at `t = −1` (`burauNeg g`), acting on `ℤ[i]²`.
* `burauNeg_eq_one_of_burauEnd_i`: so a braid of exponent sum `0` that acts trivially at
  `q = i` lies in the kernel of `burauNeg : B₃ → SL(2, ℤ)`.
* `trace_beta_mirror`: the trace on `R²` of `σ₁σ₂⁻¹σ₁⁻¹σ₂` is `−1 − (q − q⁻¹)²`, over any
  commutative ring with `q qi = 1`.

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §3.3
-/

set_option autoImplicit false

namespace QOU.StandardModel.BurauTwoBlockMatrixBridge

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing QOU.StandardModel.BurauTwoBlockEnd

/-- `i` as a unit of `ℤ[i]`. -/
def ui : GaussianIntˣ := ⟨⟨0, 1⟩, ⟨0, -1⟩, by decide, by decide⟩

theorem ui_inv_val : ((ui⁻¹ : GaussianIntˣ) : GaussianInt) = ⟨0, -1⟩ := rfl

/-- The integer Burau matrix at `t = −1`, as an endomorphism of `ℤ[i]²`. -/
noncomputable def burauNegI (g : BraidGroup 2) : Module.End GaussianInt (Fin 2 → GaussianInt) :=
  Matrix.toLin' ((Int.castRingHom GaussianInt).mapMatrix
    (burauNeg g : Matrix (Fin 2) (Fin 2) ℤ))

theorem burauNegI_mul (g h : BraidGroup 2) : burauNegI (g * h) = burauNegI g * burauNegI h := by
  simp only [burauNegI, map_mul, Matrix.SpecialLinearGroup.coe_mul, Matrix.toLin'_mul]
  rfl

/-- `g ↦ i^{e(g)} · burauNeg g`, a monoid map `B₃ → End(ℤ[i]²)`. -/
noncomputable def twisted : BraidGroup 2 →* Module.End GaussianInt (Fin 2 → GaussianInt) where
  toFun g := ((ui ^ Multiplicative.toAdd (exponentSum 2 g) : GaussianIntˣ) : GaussianInt) •
    burauNegI g
  map_one' := by
    simp [burauNegI, Matrix.toLin'_one]
    rfl
  map_mul' g h := by
    simp only [map_mul, toAdd_mul, zpow_add, Units.val_mul, burauNegI_mul]
    rw [smul_mul_smul_comm]

theorem burauEnd_i_eq_twisted (g : BraidGroup 2) :
    (burauEnd ui g : Module.End GaussianInt (Fin 2 → GaussianInt)) = twisted g := by
  have key : ((Units.coeHom _).comp (burauEnd ui)).toHomUnits = twisted.toHomUnits := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    simp only [MonoidHom.coe_toHomUnits, MonoidHom.coe_comp, Function.comp_apply,
      Units.coeHom_apply]
    change ((burauEnd ui (σ i) : Module.End GaussianInt (Fin 2 → GaussianInt))) = twisted (σ i)
    rw [burauEnd_σ]
    simp only [twisted, MonoidHom.coe_mk, OneHom.coe_mk, exponentSum_σ, toAdd_ofAdd, zpow_one,
      burauNegI, burauNeg_σ]
    apply LinearMap.ext
    intro v
    funext k
    have hneg : ((⟨0, -1⟩ : GaussianInt)) = -⟨0, 1⟩ := by decide
    fin_cases i <;> fin_cases k <;>
      simp [genUnit, gen, burauGen, Matrix.toLin'_apply, Matrix.mulVec,
        dotProduct, Fin.sum_univ_two, ui, hneg] <;> ring
  exact congrArg Units.val (congrArg (fun f => f g) key)

/-- **A braid of exponent sum `0` acting trivially at `q = i` lies in `ker burauNeg`.** -/
theorem burauNeg_eq_one_of_burauEnd_i {g : BraidGroup 2}
    (he : Multiplicative.toAdd (exponentSum 2 g) = 0) (h1 : burauEnd ui g = 1) :
    burauNeg g = 1 := by
  have h2 := burauEnd_i_eq_twisted g
  rw [h1, Units.val_one] at h2
  simp only [twisted, MonoidHom.coe_mk, OneHom.coe_mk, he, zpow_zero, Units.val_one,
    one_smul, burauNegI] at h2
  have h3 : (Int.castRingHom GaussianInt).mapMatrix
      (burauNeg g : Matrix (Fin 2) (Fin 2) ℤ) = 1 := by
    apply Matrix.toLin'.injective
    rw [← h2, Matrix.toLin'_one]
    rfl
  apply Subtype.ext
  ext k l
  have := congrArg (fun M => (M k l).re) h3
  simpa [Matrix.one_apply, apply_ite] using this

/-! ## The trace of `σ₁σ₂⁻¹σ₁⁻¹σ₂` on the block -/

/-- **`tr(σ₁σ₂⁻¹σ₁⁻¹σ₂) = −1 − (q − qi)²` on the `[2, 1]` block**, when `q qi = 1`; the
inverse of `σᵢ` is `σᵢ − (q − qi)`. -/
theorem trace_beta_mirror {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    LinearMap.trace R (Fin 2 → R)
      (gen0 q qi * (gen1 q qi - (q - qi) • 1) * (gen0 q qi - (q - qi) • 1) * gen1 q qi)
      = -1 - (q - qi) ^ 2 := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R (Fin 2)), Matrix.trace_fin_two]
  simp only [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr,
    Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply,
    gen0_apply, gen1_apply]
  simp
  linear_combination (-qi ^ 2 + qi * q - q ^ 2 - 1) * hq

end QOU.StandardModel.BurauTwoBlockMatrixBridge
