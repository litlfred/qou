import QOU.Core.QExtDerivUniversal
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic

/-!
# QOU.ContactProjection — the contact projection `π_V = Θ_A ∧ ι_ξ`, constructed

Serves `prop:categorical-q-ext-deriv-exists` and
`prop:categorical-q-ext-deriv-unique`, and the clause of `def:categorical-reeb`
that the normalisation `Θ_A(ξ) = 1` makes `π_V` idempotent.

`QOU.QExtDeriv` proves the universal property of `d_q` for an arbitrary
idempotent `π_V`. This file supplies the `π_V` of the paper and proves its
idempotency, in two layers, ring-first (a commutative ring `R`, no division).

1. **Axiomatic** (`Axiomatic`). In any `R`-algebra `Ω` with an element `Θ` and an
   `R`-linear map `ι : Ω → Ω` obeying the odd Leibniz rule on `Θ`,
   `ι(Θ ∧ β) = ι(Θ) ∧ β − Θ ∧ ι(β)`, the normalisation `ι(Θ) = 1` and
   `ι ∘ ι = 0`, the map `π_V = Θ ∧ ι` is idempotent, `π_H = 1 − π_V` equals
   `ι ∘ (Θ ∧ ·)`, and `ι ∘ π_H = 0` (horizontal forms are killed by `ι`).
2. **Exterior algebra** (`Exterior`). On the exterior algebra `Λ_R(M)` of any
   `R`-module `M` (the forms at a point, `M` the cotangent module), with
   `Θ ∈ M` and `ξ ∈ M^∨ = Hom_R(M, R)`, the contraction `ι_ξ` is Mathlib's
   `CliffordAlgebra.contractLeft ξ`; it satisfies the three hypotheses, so
   `π_V = Θ ∧ ι_ξ` is idempotent as soon as `ξ(Θ) = 1`.

The last section puts `π_V` into the `R`-linear category `ModuleCat R` and
instantiates `QOU.QExtDeriv.dq_conditions` and `QOU.QExtDeriv.existsUnique_dq`,
so in this model the two propositions hold with no idempotency hypothesis: only
`ξ(Θ) = 1`.

## Not proved here

* The de Rham differential: `d` stays an arbitrary `R`-linear morphism into the
  forms. Mathlib has no de Rham complex of an algebra in degrees above one.
* Manifold-level forms (`Θ_A` as a section, `ξ` a vector field); this is the
  pointwise algebra underneath them.
-/

namespace QOU.ContactProjection

open CategoryTheory

section Axiomatic

variable {R Ω : Type*} [CommRing R] [Ring Ω] [Algebra R Ω]

/-- The contact projection `π_V = Θ ∧ ι`: contract, then wedge with `Θ`. -/
def piV (ι : Ω →ₗ[R] Ω) (Θ : Ω) : Ω →ₗ[R] Ω :=
  LinearMap.mulLeft R Θ ∘ₗ ι

@[simp]
theorem piV_apply (ι : Ω →ₗ[R] Ω) (Θ x : Ω) : piV ι Θ x = Θ * ι x := rfl

variable {ι : Ω →ₗ[R] Ω} {Θ : Ω}

/-- **`π_V` is idempotent**, from the odd Leibniz rule of `ι` on `Θ ∧ ·`, the
normalisation `ι Θ = 1` and `ι ∘ ι = 0`:
`π_V(π_V x) = Θ ∧ (ι(Θ) ∧ ι x − Θ ∧ ι ι x) = Θ ∧ ι x`. -/
theorem piV_idem (hL : ∀ y, ι (Θ * y) = ι Θ * y - Θ * ι y) (hn : ι Θ = 1)
    (hsq : ∀ y, ι (ι y) = 0) :
    piV ι Θ ∘ₗ piV ι Θ = piV ι Θ := by
  ext x
  simp [hL, hn, hsq]

/-- `π_H = 1 − π_V` is `ι ∘ (Θ ∧ ·)`: `ι(Θ ∧ x) = x − Θ ∧ ι x`. -/
theorem one_sub_piV (hL : ∀ y, ι (Θ * y) = ι Θ * y - Θ * ι y) (hn : ι Θ = 1) :
    LinearMap.id - piV ι Θ = ι ∘ₗ LinearMap.mulLeft R Θ := by
  ext x
  simp [hL, hn]

/-- Horizontal forms are killed by `ι`: `ι ∘ π_H = 0`. -/
theorem iota_comp_one_sub_piV (hL : ∀ y, ι (Θ * y) = ι Θ * y - Θ * ι y) (hn : ι Θ = 1)
    (hsq : ∀ y, ι (ι y) = 0) :
    ι ∘ₗ (LinearMap.id - piV ι Θ) = 0 := by
  ext x
  simp [hL, hn, hsq]

end Axiomatic

section Exterior

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The contraction `ι_ξ` on `Λ_R(M)`, for `ξ ∈ M^∨`. -/
def iota (ξ : Module.Dual R M) : ExteriorAlgebra R M →ₗ[R] ExteriorAlgebra R M :=
  CliffordAlgebra.contractLeft (Q := 0) ξ

/-- The contact projection `π_V = Θ ∧ ι_ξ` on `Λ_R(M)`, for `Θ ∈ M`, `ξ ∈ M^∨`. -/
def contactProj (ξ : Module.Dual R M) (Θ : M) :
    ExteriorAlgebra R M →ₗ[R] ExteriorAlgebra R M :=
  piV (iota ξ) (ExteriorAlgebra.ι R Θ)

/-- Odd Leibniz rule of `ι_ξ` on `Θ ∧ ·`. -/
theorem iota_leibniz (ξ : Module.Dual R M) (Θ : M) (y : ExteriorAlgebra R M) :
    iota ξ (ExteriorAlgebra.ι R Θ * y) =
      iota ξ (ExteriorAlgebra.ι R Θ) * y - ExteriorAlgebra.ι R Θ * iota ξ y := by
  simp only [iota]
  rw [CliffordAlgebra.contractLeft_ι_mul, CliffordAlgebra.contractLeft_ι,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

/-- Normalisation: `ι_ξ Θ = ξ(Θ)`, so `ι_ξ Θ = 1` when `ξ(Θ) = 1`. -/
theorem iota_theta {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    iota ξ (ExteriorAlgebra.ι R Θ) = 1 := by
  simp only [iota]
  rw [CliffordAlgebra.contractLeft_ι, h, map_one]

/-- `ι_ξ ∘ ι_ξ = 0`. -/
theorem iota_iota (ξ : Module.Dual R M) (y : ExteriorAlgebra R M) :
    iota ξ (iota ξ y) = 0 :=
  CliffordAlgebra.contractLeft_contractLeft (d := ξ) y

/-- **The contact projection is idempotent** when `ξ(Θ) = 1`. -/
theorem contactProj_idem {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    contactProj ξ Θ ∘ₗ contactProj ξ Θ = contactProj ξ Θ :=
  piV_idem (iota_leibniz ξ Θ) (iota_theta h) (iota_iota ξ)

/-- `π_H = 1 − π_V = ι_ξ ∘ (Θ ∧ ·)` when `ξ(Θ) = 1`. -/
theorem one_sub_contactProj {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    LinearMap.id - contactProj ξ Θ = iota ξ ∘ₗ LinearMap.mulLeft R (ExteriorAlgebra.ι R Θ) :=
  one_sub_piV (iota_leibniz ξ Θ) (iota_theta h)

/-- `ι_ξ ∘ π_H = 0`: the horizontal part lies in `ker ι_ξ`. -/
theorem iota_comp_horizontal {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    iota ξ ∘ₗ (LinearMap.id - contactProj ξ Θ) = 0 :=
  iota_comp_one_sub_piV (iota_leibniz ξ Θ) (iota_theta h) (iota_iota ξ)

end Exterior

section Category

universe u

variable {R M : Type u} [CommRing R] [AddCommGroup M] [Module R M]

/-- The object of forms `Λ_R(M)` in the `R`-linear category `ModuleCat R`. -/
abbrev forms (R M : Type u) [CommRing R] [AddCommGroup M] [Module R M] : ModuleCat.{u} R :=
  ModuleCat.of R (ExteriorAlgebra R M)

/-- `π_V` as an endomorphism of `Λ_R(M)` in `ModuleCat R`. -/
def contactProjHom (ξ : Module.Dual R M) (Θ : M) : forms R M ⟶ forms R M :=
  ModuleCat.ofHom (contactProj ξ Θ)

theorem contactProjHom_idem {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1) :
    contactProjHom ξ Θ ≫ contactProjHom ξ Θ = contactProjHom ξ Θ := by
  ext x
  exact LinearMap.congr_fun (contactProj_idem h) x

/-- **Existence, contact case** (`prop:categorical-q-ext-deriv-exists`): for any
`R`-linear `d : X → Λ_R(M)` and `ξ(Θ) = 1`, the morphism
`d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d` with `π_V = Θ ∧ ι_ξ` satisfies
`π_H ∘ d_q = q⁻¹ π_H ∘ d` and `π_V ∘ d_q = π_V ∘ d`. -/
theorem contact_dq_conditions {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1)
    {X : ModuleCat.{u} R} (d : X ⟶ forms R M) (qinv : R) :
    QExtDeriv.dq qinv d (contactProjHom ξ Θ) ≫ QExtDeriv.horiz (contactProjHom ξ Θ) =
        qinv • (d ≫ QExtDeriv.horiz (contactProjHom ξ Θ)) ∧
      QExtDeriv.dq qinv d (contactProjHom ξ Θ) ≫ contactProjHom ξ Θ =
        d ≫ contactProjHom ξ Θ :=
  QExtDeriv.dq_conditions (contactProjHom_idem h)

/-- **Uniqueness, contact case** (`prop:categorical-q-ext-deriv-unique`): for any
`R`-linear `d : X → Λ_R(M)` and `ξ(Θ) = 1`, `d_q` is the only morphism `D` with
`π_H ∘ D = q⁻¹ π_H ∘ d` and `π_V ∘ D = π_V ∘ d`, for `π_V = Θ ∧ ι_ξ`. -/
theorem contact_existsUnique_dq {ξ : Module.Dual R M} {Θ : M} (h : ξ Θ = 1)
    {X : ModuleCat.{u} R} (d : X ⟶ forms R M) (qinv : R) :
    ∃! D : X ⟶ forms R M,
      D ≫ QExtDeriv.horiz (contactProjHom ξ Θ) =
          qinv • (d ≫ QExtDeriv.horiz (contactProjHom ξ Θ)) ∧
        D ≫ contactProjHom ξ Θ = d ≫ contactProjHom ξ Θ :=
  QExtDeriv.existsUnique_dq (contactProjHom_idem h)

end Category

end QOU.ContactProjection
