import QOU.Core.Basic
import QOU.Core.QDifferentialGeometry


/-!
# QOU.CategoricalQConnection.unique — `∇_q` characterised by its scaling law

Write `Θ = ι_ξ∇ ≫ θ_∇ : A → A ⊗ Ω¹` for the Reeb-flow term. A morphism
`∇_q : A → A ⊗ Ω¹` obeys the **scaling law** when its deviation from `Θ` is the
deviation of `∇` from `Θ` scaled by `q⁻¹`, written without an inverse:

  `q · (∇_q − Θ) = ∇ − Θ`.

Over any commutative ring `R` with `q` a unit (`q · qinv = 1`), the scaling law
has exactly one solution, `∇_q = q⁻¹ ∇ + (1 − q⁻¹) Θ`. The structure
`CategoricalQConnectionScaling` records a q-connection by this law, with no
formula for `∇_q`; uniqueness is then a theorem (cancellation of the unit `q`),
and the q-connection morphism of every `CategoricalQConnection` satisfies the law.

LaTeX: `\label{prop:categorical-q-connection-unique}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-q-connection-unique
- [connes1994] Noncommutative Geometry
-/

namespace QOU

open CategoryTheory
open MonoidalCategory

universe u v

/-- **The scaling law determines `∇_q`.** Over an `R`-linear category, for a unit
`q` (`q · qinv = 1`) and morphisms `∇, Θ : X → Y`, a morphism `N : X → Y`
satisfies `q · (N − Θ) = ∇ − Θ` if and only if `N = q⁻¹ ∇ + (1 − q⁻¹) Θ`. -/
-- Ref: [connes1994] Noncommutative Geometry
theorem CategoricalQConnection.scaling_iff {R : Type*} [CommRing R]
    {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C] {X Y : C}
    (q qinv : R) (q_unit : q * qinv = 1) (nabla Θ N : X ⟶ Y) :
    q • (N - Θ) = nabla - Θ ↔ N = qinv • nabla + (1 - qinv) • Θ := by
  have h1 : qinv * q = 1 := by rw [mul_comm, q_unit]
  constructor
  · intro h
    have hN : N - Θ = qinv • (nabla - Θ) := by
      rw [← h, smul_smul, h1, one_smul]
    calc N = (N - Θ) + Θ := by abel
      _ = qinv • (nabla - Θ) + Θ := by rw [hN]
      _ = qinv • nabla + (1 - qinv) • Θ := by
        rw [smul_sub, sub_smul, one_smul]; abel
  · intro h
    rw [h]
    calc q • (qinv • nabla + (1 - qinv) • Θ - Θ)
        = q • (qinv • (nabla - Θ)) := by
          congr 1; rw [smul_sub, sub_smul, one_smul]; abel
      _ = nabla - Θ := by rw [smul_smul, q_unit, one_smul]

/-- **Categorical q-connection, characterised by its scaling law.** The same data
as `CategoricalQConnection`, but `∇_q` is constrained only by the inverse-free
scaling law `q · (∇_q − Θ) = ∇ − Θ`, `Θ = ι_ξ∇ ≫ θ_∇`, not by a formula. -/
-- Ref: [connes1994] Noncommutative Geometry
structure CategoricalQConnectionScaling (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] [Linear Archimedean.R_q C] where
  /-- The Frobenius–Hopf object `A`. -/
  A : C
  /-- The object of 1-forms `Ω¹`. -/
  Omega1 : C
  /-- The classical connection `∇ : A → A ⊗ Ω¹`. -/
  nabla : A ⟶ (A ⊗ Omega1)
  /-- The contracted connection `ι_ξ∇`. -/
  xi_contract_nabla : A ⟶ A
  /-- The canonical 1-form `θ_∇`. -/
  theta_nabla : A ⟶ (A ⊗ Omega1)
  /-- The deformation parameter `q ∈ R_q`. -/
  q : Archimedean.R_q
  /-- The inverse `q⁻¹ ∈ R_q`. -/
  qinv : Archimedean.R_q
  /-- `q` is a unit: `q · q⁻¹ = 1`. -/
  q_unit : q * qinv = 1
  /-- The q-deformed connection `∇_q : A → A ⊗ Ω¹`. -/
  nabla_q : A ⟶ (A ⊗ Omega1)
  /-- **Scaling law**: `q · (∇_q − Θ) = ∇ − Θ`. -/
  scaling :
    q • (nabla_q - xi_contract_nabla ≫ theta_nabla)
      = nabla - xi_contract_nabla ≫ theta_nabla

/-- **Uniqueness of the categorical q-connection.**

    1. Two q-connections characterised by the scaling law, on the same objects
       `A`, `Ω¹` and with the same `∇`, `ι_ξ∇`, `θ_∇`, `q`, `q⁻¹`, have the same
       `∇_q` — indeed it is `q⁻¹ ∇ + (1 − q⁻¹)(ι_ξ∇ ≫ θ_∇)`.
    2. The q-connection morphism of every `CategoricalQConnection` obeys the
       scaling law, so the two descriptions single out the same morphism. -/
-- Ref: [connes1994] Noncommutative Geometry
theorem CategoricalQConnection.unique
    (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    [Preadditive C] [Linear Archimedean.R_q C] :
    (∀ {A Omega1 : C} (nabla theta : A ⟶ A ⊗ Omega1) (xi : A ⟶ A)
        (q qinv : Archimedean.R_q) (_ : q * qinv = 1)
        (N₁ N₂ : A ⟶ A ⊗ Omega1),
        q • (N₁ - xi ≫ theta) = nabla - xi ≫ theta →
        q • (N₂ - xi ≫ theta) = nabla - xi ≫ theta →
        N₁ = N₂ ∧ N₁ = qinv • nabla + (1 - qinv) • (xi ≫ theta)) ∧
    (∀ c : CategoricalQConnection C,
        c.q • (c.nabla_q - c.xi_contract_nabla ≫ c.theta_nabla)
          = c.nabla - c.xi_contract_nabla ≫ c.theta_nabla) := by
  refine ⟨?_, ?_⟩
  · intro A Omega1 nabla theta xi q qinv q_unit N₁ N₂ h₁ h₂
    have e₁ := (CategoricalQConnection.scaling_iff q qinv q_unit nabla _ N₁).1 h₁
    have e₂ := (CategoricalQConnection.scaling_iff q qinv q_unit nabla _ N₂).1 h₂
    exact ⟨e₁.trans e₂.symm, e₁⟩
  · intro c
    exact (CategoricalQConnection.scaling_iff c.q c.qinv c.q_unit c.nabla _ c.nabla_q).2
      c.nabla_q_formula

/-- Two `CategoricalQConnectionScaling` structures over the same `A`, `Ω¹` that
agree on `∇`, `ι_ξ∇`, `θ_∇`, `q` and `q⁻¹` agree on `∇_q`. -/
-- Ref: [connes1994] Noncommutative Geometry
theorem CategoricalQConnectionScaling.nabla_q_eq
    {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] [Linear Archimedean.R_q C] {A Omega1 : C}
    (nabla theta : A ⟶ A ⊗ Omega1) (xi : A ⟶ A) (q qinv : Archimedean.R_q)
    (hu₁ hu₂ : q * qinv = 1) (N₁ N₂ : A ⟶ A ⊗ Omega1)
    (s₁ : q • (N₁ - xi ≫ theta) = nabla - xi ≫ theta)
    (s₂ : q • (N₂ - xi ≫ theta) = nabla - xi ≫ theta) :
    (⟨A, Omega1, nabla, xi, theta, q, qinv, hu₁, N₁, s₁⟩ : CategoricalQConnectionScaling C)
      = ⟨A, Omega1, nabla, xi, theta, q, qinv, hu₂, N₂, s₂⟩ := by
  have e₁ := (CategoricalQConnection.scaling_iff q qinv hu₁ nabla _ N₁).1 s₁
  have e₂ := (CategoricalQConnection.scaling_iff q qinv hu₁ nabla _ N₂).1 s₂
  have : N₁ = N₂ := e₁.trans e₂.symm
  subst this
  rfl

end QOU
