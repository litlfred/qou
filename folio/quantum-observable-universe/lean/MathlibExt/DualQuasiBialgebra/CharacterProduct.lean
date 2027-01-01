import MathlibExt.DualQuasiBialgebra.LineProduct
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Characters of a product, and the character of a state

`H` and `K` are bialgebras over a commutative ring `R`. A character is an algebra map to `R`.

* `charProd`: the characters of `H ⊗ K` are the pairs of a character of `H` and a character of `K`.
* `charLine`: the characters of the symmetry `R[ℤ]` of a line are the units of `R`: the unit `u` sends the charge `n` to `uⁿ`.
* `Comod.act_tensor`: a character acts on `X ⊗ Y` by acting on both factors.
* `Comod.hom_act`: a map of comodules commutes with the action of every character.
* `Comod.braid_eigen`: so if `v` and `w` are eigenvectors of a character with values `a` and `b`, the crossing of `v ⊗ w` is an
  eigenvector with value `a b`. **A crossing keeps the total character.** It need not keep the characters of the two factors apart.

Reference: C. Kassel, *Quantum groups*, Springer 1995, Chapter III.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory

namespace DualQuasiBialgebra

universe u

/-- **The characters of a product are the pairs of characters.** -/
noncomputable def charProd {R H K : Type*} [CommRing R] [Ring H] [Algebra R H] [Ring K] [Algebra R K] :
    (H →ₐ[R] R) × (K →ₐ[R] R) ≃ (H ⊗[R] K →ₐ[R] R) where
  toFun χ := Algebra.TensorProduct.lift χ.1 χ.2 fun _ _ => Commute.all _ _
  invFun ψ := (ψ.comp Algebra.TensorProduct.includeLeft, ψ.comp Algebra.TensorProduct.includeRight)
  left_inv χ := by ext <;> simp
  right_inv ψ := Algebra.TensorProduct.ext (by ext; simp) (by ext; simp)

/-- **The characters of the symmetry of a line are the units.** -/
noncomputable def charLine (R : Type*) [CommRing R] : Rˣ ≃ (MonoidAlgebra R (Multiplicative ℤ) →ₐ[R] R) :=
  (zpowersHom Rˣ).trans ((MonoidHom.toHomUnitsMulEquiv (G := Multiplicative ℤ) (M := R)).symm.toEquiv.trans
    (MonoidAlgebra.lift R R (Multiplicative ℤ)))

/-- The unit `u` sends the charge `n` to `uⁿ`. -/
theorem charLine_apply (R : Type*) [CommRing R] (u : Rˣ) (n : ℤ) :
    charLine R u (MonoidAlgebra.of R _ (Multiplicative.ofAdd n)) = ((u ^ n : Rˣ) : R) := by
  simp [charLine]

namespace Comod

variable {R H : Type u} [CommRing R] [Ring H] [Bialgebra R H] {X Y : Comod (DualQuasiBialgebra.ofBialgebra R H)}

/-- The action of a character on a comodule. -/
noncomputable def charAct (X : Comod (DualQuasiBialgebra.ofBialgebra R H)) (χ : H →ₐ[R] R) : X.carrier →ₗ[R] X.carrier :=
  X.coaction.act (Convolution.of χ.toLinearMap)

/-- **Maps of comodules commute with the action of a character.** -/
theorem hom_act (f : X ⟶ Y) (χ : H →ₐ[R] R) (v : X.carrier) : f.lin (X.charAct χ v) = Y.charAct χ (f.lin v) :=
  f.covariant.map_act (Convolution.of χ.toLinearMap) v

/-- **A character acts on `X ⊗ Y` by acting on both factors.** -/
theorem act_tensor (χ : H →ₐ[R] R) (v : X.carrier) (w : Y.carrier) :
    (X ⊗ Y).charAct χ (v ⊗ₜ[R] w) = X.charAct χ v ⊗ₜ[R] Y.charAct χ w := by
  have h := ((X.coaction.tensor Y.coaction).covariant_push (DualQuasiBialgebra.ofBialgebra R H).mul).map_act
    (Convolution.of χ.toLinearMap) (v ⊗ₜ[R] w)
  refine h.symm.trans ?_
  have h' := Coaction.act_tmul X.coaction Y.coaction (Convolution.of χ.toLinearMap) (Convolution.of χ.toLinearMap)
    (pull (DualQuasiBialgebra.ofBialgebra R H).mul (Convolution.of χ.toLinearMap)) (fun a b => map_mul χ a b)
  exact LinearMap.congr_fun h' (v ⊗ₜ[R] w)

/-- **A crossing keeps the total character.** -/
theorem braid_eigen (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)) (χ : H →ₐ[R] R) {a b : R} {v : X.carrier}
    {w : Y.carrier} (hv : X.charAct χ v = a • v) (hw : Y.charAct χ w = b • w) :
    letI := braided T
    (Y ⊗ X).charAct χ ((β_ X Y).hom.lin (v ⊗ₜ[R] w)) = (a * b) • (β_ X Y).hom.lin (v ⊗ₜ[R] w) := by
  let _ := braided T
  rw [← hom_act, act_tensor, hv, hw, TensorProduct.smul_tmul_smul, map_smul]

end Comod

end DualQuasiBialgebra
