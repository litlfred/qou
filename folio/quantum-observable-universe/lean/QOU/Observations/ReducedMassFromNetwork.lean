import MathlibExt.Electrical.NonabelianKron
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The reduced mass as a Kron reduction (series conductance)

Model reading (a Conditional input, not derived here): the inertia `m` of a strand is the weight
(conductance) of an edge of the strand network, so the kinetic quadratic form of a chain
`A -- M -- B` is the Dirichlet energy `½ (m₁ a² + m₂ b²)` with `a`, `b` the potential drops.

Derived here, over a generic commutative ring `R` (§7c, no ordering):
* eliminating the middle node `M` (the repo's `elim`, one-vertex Schur complement) leaves the
  conductance `m₁ m₂ / (m₁ + m₂)` between `A` and `B` (`series_conductance`);
* the same algebra gives the Dirichlet-principle split
  `m₁ a² + m₂ b² = μ (a+b)² + (m₁+m₂)(a - m₂(a+b)/(m₁+m₂))²` (`dirichlet_split`),
  i.e. the relative part carries `μ`.
The conditional premise `InertiaIsEdgeWeight` is the only assumption.
-/

set_option autoImplicit false

open Finset

namespace QOU.Observations.ReducedMassFromNetwork

/-- Reduced mass = series combination. -/
def mu {R : Type*} [Field R] (m₁ m₂ : R) : R := m₁ * m₂ / (m₁ + m₂)

/-- Series conductance on the path `0 -- 1 -- 2` with edge weights `m₁` (0-1) and `m₂` (1-2):
eliminating the middle node of the Laplacian yields `-(m₁ m₂ / (m₁+m₂))` between the ends,
i.e. conductance `m₁ m₂ dinv` where `dinv` inverts `m₁+m₂`. -/
theorem series_conductance {R : Type*} [CommRing R] (m₁ m₂ dinv : R)
    (c : Fin 3 → Fin 3 → R) (h01 : c 0 1 = m₁) (h12 : c 1 2 = m₂) (h02 : c 0 2 = 0) :
    -(MathlibExt.Electrical.elim (MathlibExt.Electrical.lapOf c) 1 dinv 0 2) = m₁ * m₂ * dinv := by
  rw [MathlibExt.Electrical.elim_star_center c 1 dinv (by decide) (by decide) (by decide) h02]
  rw [h01, h12]

/-- Dirichlet-principle split of the two-edge quadratic form. -/
theorem dirichlet_split {K : Type*} [Field K] (m₁ m₂ a b : K) (h : m₁ + m₂ ≠ 0) :
    m₁ * a ^ 2 + m₂ * b ^ 2
      = mu m₁ m₂ * (a + b) ^ 2 + (m₁ + m₂) * (a - m₂ * (a + b) / (m₁ + m₂)) ^ 2 := by
  unfold mu
  field_simp
  ring

/-- Law `1/μ = 1/m₁ + 1/m₂`. -/
theorem inv_mu {K : Type*} [Field K] (m₁ m₂ : K) (h₁ : m₁ ≠ 0) (h₂ : m₂ ≠ 0)
    (_h : m₁ + m₂ ≠ 0) : (mu m₁ m₂)⁻¹ = m₁⁻¹ + m₂⁻¹ := by
  unfold mu
  field_simp
  ring

/-- Non-commutative parallel-sum identity (division ring, so any `q`-deformed weights):
`(m₁⁻¹ + m₂⁻¹)⁻¹ = m₂ (m₁+m₂)⁻¹ m₁`; the series law needs no commutativity. -/
theorem parallel_sum {D : Type*} [DivisionRing D] (m₁ m₂ : D) (h₁ : m₁ ≠ 0) (h₂ : m₂ ≠ 0)
    (h : m₁ + m₂ ≠ 0) : (m₂ * (m₁ + m₂)⁻¹ * m₁) * (m₁⁻¹ + m₂⁻¹) = 1 := by
  have e : m₁⁻¹ + m₂⁻¹ = m₁⁻¹ * (m₁ + m₂) * m₂⁻¹ := by
    rw [mul_add, add_mul, inv_mul_cancel₀ h₁, one_mul, mul_assoc m₁⁻¹ m₂ m₂⁻¹,
      mul_inv_cancel₀ h₂, mul_one, add_comm]
  rw [e]
  calc m₂ * (m₁ + m₂)⁻¹ * m₁ * (m₁⁻¹ * (m₁ + m₂) * m₂⁻¹)
      = m₂ * (m₁ + m₂)⁻¹ * (m₁ * m₁⁻¹) * (m₁ + m₂) * m₂⁻¹ := by simp only [mul_assoc]
    _ = 1 := by
      rw [mul_inv_cancel₀ h₁, mul_one, mul_assoc m₂, inv_mul_cancel₀ h, mul_one,
        mul_inv_cancel₀ h₂]

/-- Conditional premise: the kinetic form of the two-body pair is the Dirichlet energy of the
strand-pair network with inertias as edge weights. -/
class InertiaIsEdgeWeight (K : Type*) [Field K] (m₁ m₂ : K) (T : K → K → K) : Prop where
  form : ∀ a b : K, T a b = m₁ * a ^ 2 + m₂ * b ^ 2

theorem relative_inertia {K : Type*} [Field K] {m₁ m₂ : K} {T : K → K → K}
    [InertiaIsEdgeWeight K m₁ m₂ T] (h : m₁ + m₂ ≠ 0) (a b : K) :
    T a b = mu m₁ m₂ * (a + b) ^ 2 + (m₁ + m₂) * (a - m₂ * (a + b) / (m₁ + m₂)) ^ 2 := by
  have := InertiaIsEdgeWeight.form (T := T) (m₁ := m₁) (m₂ := m₂) a b
  rw [this, dirichlet_split m₁ m₂ a b h]

end QOU.Observations.ReducedMassFromNetwork
