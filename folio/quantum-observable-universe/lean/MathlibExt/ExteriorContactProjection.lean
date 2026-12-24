import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic

/-!
# MathlibExt.ContactProjection — the contact projection `π_V = Θ ∧ ι_ξ` on an exterior algebra

Ring-first (a commutative ring `R`, no division), and Mathlib-level: nothing here
is specific to the paper.

1. **Axiomatic** (`Axiomatic`). In any `R`-algebra `Ω` with an element `Θ` and an
   `R`-linear map `ι : Ω → Ω` obeying the odd Leibniz rule on `Θ`,
   `ι(Θ ∧ β) = ι(Θ) ∧ β − Θ ∧ ι(β)`, the normalisation `ι(Θ) = 1` and
   `ι ∘ ι = 0`, the map `π_V = Θ ∧ ι` is idempotent, `π_H = 1 − π_V` equals
   `ι ∘ (Θ ∧ ·)`, and `ι ∘ π_H = 0` (horizontal forms are killed by `ι`).
2. **Exterior algebra** (`Exterior`). On the exterior algebra `Λ_R(M)` of any
   `R`-module `M` (the forms at a point, `M` the cotangent module), with
   `Θ ∈ M` and `ξ ∈ M^∨ = Hom_R(M, R)`, the contraction `ι_ξ` is Mathlib's
   `CliffordAlgebra.contractLeft ξ`; it satisfies the three hypotheses, so
   `π_V = Θ ∧ ι_ξ` is idempotent as soon as `ξ(Θ) = 1`. It also satisfies the
   Cartan relation `ι_ξ ∘ (Θ ∧ ·) + (Θ ∧ ·) ∘ ι_ξ = ξ(Θ)` (`iota_mulLeft_add`).

The paper's categorical form, and its use for the `q`-exterior derivative, is
`QOU.ContactProjection` (`QOU/Core/ContactProjection.lean`).
-/

namespace MathlibExt.ContactProjection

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

/-- The Cartan relation `ι_ξ(Θ ∧ y) + Θ ∧ ι_ξ y = ξ(Θ) y`. -/
theorem iota_mulLeft_add (ξ : Module.Dual R M) (Θ : M) (y : ExteriorAlgebra R M) :
    iota ξ (ExteriorAlgebra.ι R Θ * y) + ExteriorAlgebra.ι R Θ * iota ξ y = ξ Θ • y := by
  simp only [iota]
  rw [CliffordAlgebra.contractLeft_ι_mul, sub_add_cancel]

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


end MathlibExt.ContactProjection
