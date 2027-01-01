import QOU.Core.Instanton
import QOU.Core.TrivialWitness
import QOU.Core.QExtDerivUniversal
import QOU.Core.ContactProjection
import MathlibExt.ExteriorContactProjection
import Mathlib.Algebra.Category.ModuleCat.Basic


/-!
# QOU.CategoricalQExtDeriv.exists — existence of the categorical q-exterior derivative

d_q = q⁻¹ d + (1 - q⁻¹) π_V ∘ d is a morphism in 𝐂, composed from
the de Rham differential, the vertical projection, and scalar
operations.

LaTeX: `\label{prop:categorical-q-ext-deriv-exists}`

**Block reference.** The block cites `QOU.QExtDeriv.dq_conditions` (in
`QOU.Core.QExtDerivUniversal`, imported above): for `d : X ⟶ Y` and an
idempotent `π_V : Y ⟶ Y` in an `R`-linear preadditive category, `d_q`
satisfies the two component conditions `π_H ∘ d_q = q⁻¹ π_H ∘ d` and
`π_V ∘ d_q = π_V ∘ d`. The inhabitation theorem below is kept, but it is not
the block's content.

## References

- [leitner2026] §2-quantum-observable-universes/categorical-q-ext-deriv-exists
- [majid2002] A Quantum Groups Primer (Cambridge UP), §5
-/

universe u v

namespace QOU

/-- **Existence of the categorical q-exterior derivative.** Was the axiom
    `CategoricalQExtDeriv.exists_axiom`; proved 2026-11-15 (bean `qou-n2un`).

    Witness: the Frobenius–Hopf object at the tensor unit
    (`QOU.TrivialWitness.unitFrobHopf`, which exists in every braided monoidal
    category), with `d = π_V = 𝟙` and `q = q⁻¹ = 1`.

    **Scope.** This shows the structure is inhabited in every braided monoidal
    category, so the former axiom was consistent. It also shows existence is
    cheap: `CategoricalQExtDeriv` places no law on `d` (no `d ≫ d = 0`, no
    Leibniz rule) and no compatibility between `π_V` and `d`, so it does not
    pin down a q-exterior derivative. A non-trivial `d_q` needs those laws in
    the structure. -/
theorem CategoricalQExtDeriv.exists
    (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C] :
    Nonempty (CategoricalQExtDeriv C) :=
  ⟨{ frobHopf := QOU.TrivialWitness.unitFrobHopf C
     d_classical := CategoryTheory.CategoryStruct.id _
     proj_V := CategoryTheory.CategoryStruct.id _
     q := 1
     qinv := 1
     q_mul_qinv := mul_one 1
     proj_V_idem := CategoryTheory.Category.comp_id _ }⟩

end QOU

/-! ## The contact projection on the exterior algebra

The exterior algebra `Λ_R(M)` of an `R`-module `M` (the forms at a point), with
`Θ ∈ M` and `ξ ∈ M^∨`, is an object of the `R`-linear category `ModuleCat R`.
Mathlib's contraction `ι_ξ` and the wedge `Θ ∧ ·` satisfy `ι_ξ² = 0` and, when
`ξ(Θ) = 1`, the Cartan relation; so `QOU.ContactProjection` applies, and both
propositions hold for `π_V = Θ ∧ ι_ξ` with no idempotency hypothesis. The
differential `d` is any morphism into the forms. -/

namespace QOU.ContactProjection.Exterior

open CategoryTheory

universe w

variable {R M : Type w} [CommRing R] [AddCommGroup M] [Module R M]

/-- The forms `Λ_R(M)` as an object of `ModuleCat R`. -/
abbrev forms (R M : Type w) [CommRing R] [AddCommGroup M] [Module R M] : ModuleCat.{w} R :=
  ModuleCat.of R (ExteriorAlgebra R M)

/-- The contraction `ι_ξ` as an endomorphism of the forms. -/
def iotaHom (ξ : Module.Dual R M) : forms R M ⟶ forms R M :=
  ModuleCat.ofHom (MathlibExt.ContactProjection.iota ξ)

/-- The wedge `Θ ∧ ·` as an endomorphism of the forms. -/
def thetaHom (Θ : M) : forms R M ⟶ forms R M :=
  ModuleCat.ofHom (LinearMap.mulLeft R (ExteriorAlgebra.ι R Θ))

theorem iotaHom_sq (ξ : Module.Dual R M) : iotaHom ξ ≫ iotaHom ξ = 0 := by
  ext x
  exact MathlibExt.ContactProjection.iota_iota ξ x

theorem cartan {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    iotaHom ξ ≫ thetaHom Θ + thetaHom Θ ≫ iotaHom ξ = 𝟙 (forms R M) := by
  ext x
  change ExteriorAlgebra.ι R Θ * MathlibExt.ContactProjection.iota ξ x +
      MathlibExt.ContactProjection.iota ξ (ExteriorAlgebra.ι R Θ * x) = x
  rw [add_comm, MathlibExt.ContactProjection.iota_mulLeft_add, h, one_smul]

/-- `piV` of these two morphisms is Mathlib-level `contactProj`. -/
theorem piV_eq (ξ : Module.Dual R M) (Θ : M) :
    piV (iotaHom ξ) (thetaHom Θ) =
      ModuleCat.ofHom (MathlibExt.ContactProjection.contactProj ξ Θ) := rfl

/-- **Existence on the exterior algebra** (`prop:categorical-q-ext-deriv-exists`,
contact case): for `ξ(Θ) = 1` and any `R`-linear `d : X → Λ_R(M)`, `d_q` built
with `π_V = Θ ∧ ι_ξ` satisfies both component conditions. -/
theorem exterior_dq_conditions {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1)
    {X : ModuleCat.{w} R} (d : X ⟶ forms R M) (qinv : R) :
    QExtDeriv.dq qinv d (piV (iotaHom ξ) (thetaHom Θ)) ≫
          QExtDeriv.horiz (piV (iotaHom ξ) (thetaHom Θ)) =
        qinv • (d ≫ QExtDeriv.horiz (piV (iotaHom ξ) (thetaHom Θ))) ∧
      QExtDeriv.dq qinv d (piV (iotaHom ξ) (thetaHom Θ)) ≫ piV (iotaHom ξ) (thetaHom Θ) =
        d ≫ piV (iotaHom ξ) (thetaHom Θ) :=
  contact_dq_conditions (iotaHom_sq ξ) (cartan h) d qinv

/-- **Uniqueness on the exterior algebra** (`prop:categorical-q-ext-deriv-unique`,
contact case). -/
theorem exterior_existsUnique_dq {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1)
    {X : ModuleCat.{w} R} (d : X ⟶ forms R M) (qinv : R) :
    ∃! D : X ⟶ forms R M,
      D ≫ QExtDeriv.horiz (piV (iotaHom ξ) (thetaHom Θ)) =
          qinv • (d ≫ QExtDeriv.horiz (piV (iotaHom ξ) (thetaHom Θ))) ∧
        D ≫ piV (iotaHom ξ) (thetaHom Θ) = d ≫ piV (iotaHom ξ) (thetaHom Θ) :=
  contact_existsUnique_dq (iotaHom_sq ξ) (cartan h) d qinv

end QOU.ContactProjection.Exterior
