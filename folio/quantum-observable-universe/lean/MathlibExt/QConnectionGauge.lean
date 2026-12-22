import Mathlib.RingTheory.Derivation.Basic

/-!
# MathlibExt.QConnectionGauge — gauge inheritance of `∇ ↦ ∇_q`, commutative model

Serves `prop:categorical-q-connection-gauge-inheritance` and the bean asking for
gauge equivariance of `prop:categorical-q-connection-unique`.

The block asks when `∇ ↦ ∇_q = q⁻¹ ∇ + (1 − q⁻¹) (ι_ξ ∇) Θ_A` carries a
translation of `∇` by a derivation to a translation of `∇_q` by a derivation.
The difference is `q⁻¹ δ + (1 − q⁻¹) (ι_ξ δ) Θ_A` for `δ = ∇₂ − ∇₁`, and the
point is whether the second term obeys the Leibniz rule.

This file proves it in the **commutative model**, ring-first: `R` a commutative
ring, `A` a commutative `R`-algebra, `Ω` an `A`-module (the one-forms, a
symmetric bimodule), `ι_ξ : Ω → A` an `A`-linear contraction, `Θ_A ∈ Ω`, and
`q⁻¹ ∈ R` any scalar (no inverse is taken, so invertibility of `q` is not
used). A connection term is an `R`-linear map `A → Ω`.

1. `nablaQ` is `R`-linear in `∇` (`nablaQ_sub`, `nablaQ_add`, `nablaQ_smul`), so
   `∇_{q,2} − ∇_{q,1} = (∇₂ − ∇₁)_q`: the map is affine in `∇` with linear part
   the same formula.
2. If `δ` is a derivation, so is `(ι_ξ δ) Θ_A` (`reebTermDer`), because
   `a ↦ ι_ξ(δ a) Θ_A` is `δ` followed by the `A`-linear map `ω ↦ ι_ξ(ω) Θ_A`.
3. Hence (`gauge_inheritance`) if `∇₂ − ∇₁` is a derivation then so is
   `∇_{q,2} − ∇_{q,1}`, and it equals `q⁻¹ δ + (1 − q⁻¹) (ι_ξ δ) Θ_A`.

## Not proved here

The noncommutative case: when `A` is not commutative, or `Ω` not a symmetric
bimodule, `ω ↦ ι_ξ(ω) Θ_A` need not be a bimodule map (it needs `Θ_A` to commute
with `A`). That case is `QOU.QConnectionGauge.FormBimodule.gauge_inheritance`.
-/

namespace MathlibExt.QConnectionGauge

variable {R A Ω : Type*} [CommRing R] [CommRing A] [Algebra R A]
  [AddCommGroup Ω] [Module A Ω] [Module R Ω] [IsScalarTower R A Ω]

/-- The `A`-linear map `ω ↦ ι_ξ(ω) Θ_A` (contract along `ξ`, then multiply the
contact form). -/
def reebMap (ι : Ω →ₗ[A] A) (Θ : Ω) : Ω →ₗ[A] Ω :=
  LinearMap.toSpanSingleton A Ω Θ ∘ₗ ι

@[simp]
theorem reebMap_apply (ι : Ω →ₗ[A] A) (Θ ω : Ω) : reebMap ι Θ ω = ι ω • Θ := rfl

/-- The `q`-connection term `∇_q = q⁻¹ ∇ + (1 − q⁻¹) (ι_ξ ∇) Θ_A`, for an
`R`-linear connection term `∇ : A → Ω`. -/
def nablaQ (qinv : R) (ι : Ω →ₗ[A] A) (Θ : Ω) (nabla : A →ₗ[R] Ω) : A →ₗ[R] Ω :=
  qinv • nabla + (1 - qinv) • ((reebMap ι Θ).restrictScalars R ∘ₗ nabla)

variable (qinv : R) (ι : Ω →ₗ[A] A) (Θ : Ω)

theorem nablaQ_add (n₁ n₂ : A →ₗ[R] Ω) :
    nablaQ qinv ι Θ (n₁ + n₂) = nablaQ qinv ι Θ n₁ + nablaQ qinv ι Θ n₂ := by
  simp only [nablaQ, LinearMap.comp_add, smul_add]
  abel

theorem nablaQ_smul (c : R) (n : A →ₗ[R] Ω) :
    nablaQ qinv ι Θ (c • n) = c • nablaQ qinv ι Θ n := by
  simp only [nablaQ, LinearMap.comp_smul, smul_add, smul_comm c]

/-- **Affine dependence**: `∇_{q,2} − ∇_{q,1} = (∇₂ − ∇₁)_q`. -/
theorem nablaQ_sub (n₁ n₂ : A →ₗ[R] Ω) :
    nablaQ qinv ι Θ n₂ - nablaQ qinv ι Θ n₁ = nablaQ qinv ι Θ (n₂ - n₁) := by
  simp only [nablaQ, LinearMap.comp_sub, smul_sub]
  abel

/-- The Reeb term of a derivation is a derivation: `a ↦ ι_ξ(δ a) Θ_A`. -/
def reebTermDer (δ : Derivation R A Ω) : Derivation R A Ω :=
  (reebMap ι Θ).compDer δ

@[simp]
theorem reebTermDer_apply (δ : Derivation R A Ω) (a : A) :
    reebTermDer ι Θ δ a = ι (δ a) • Θ := rfl

/-- The `q`-deformation of a derivation, `q⁻¹ δ + (1 − q⁻¹) (ι_ξ δ) Θ_A`, as a
derivation. -/
def derQ (δ : Derivation R A Ω) : Derivation R A Ω :=
  qinv • δ + (1 - qinv) • reebTermDer ι Θ δ

theorem derQ_toLinearMap (δ : Derivation R A Ω) :
    (derQ qinv ι Θ δ : A →ₗ[R] Ω) = nablaQ qinv ι Θ (δ : A →ₗ[R] Ω) := by
  ext a
  simp [derQ, nablaQ]

/-- **Gauge inheritance, commutative model.** If two connection terms differ by a
derivation `δ`, their `q`-deformations differ by the derivation
`q⁻¹ δ + (1 − q⁻¹) (ι_ξ δ) Θ_A`. -/
theorem gauge_inheritance (n₁ n₂ : A →ₗ[R] Ω) (δ : Derivation R A Ω)
    (h : n₂ - n₁ = δ) :
    ∃ δq : Derivation R A Ω,
      nablaQ qinv ι Θ n₂ - nablaQ qinv ι Θ n₁ = δq ∧
        ∀ a, δq a = qinv • δ a + (1 - qinv) • (ι (δ a) • Θ) :=
  ⟨derQ qinv ι Θ δ, by rw [nablaQ_sub, h, derQ_toLinearMap],
    fun a => by simp [derQ]⟩

end MathlibExt.QConnectionGauge
