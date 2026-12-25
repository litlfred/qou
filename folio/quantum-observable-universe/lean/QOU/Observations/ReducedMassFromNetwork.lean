import MathlibExt.Electrical.NonabelianKron
import Mathlib.Tactic.LinearCombination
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
  `m₁ a² + m₂ b² = μ (a+b)² + (m₁+m₂)(a - m₂ s (a+b))²` (`dirichlet_split`),
  i.e. the relative part carries `μ`.
No division is used: inverses are carried as hypotheses `s (m₁+m₂) = 1`, `m i = 1`.
The conditional premise `InertiaIsEdgeWeight` is the only assumption.
-/

set_option autoImplicit false

open Finset

namespace QOU.Observations.ReducedMassFromNetwork

/-- Reduced mass = series combination, `μ = m₁ m₂ s` with `s` an inverse of `m₁ + m₂`. -/
def mu {R : Type*} [CommRing R] (m₁ m₂ s : R) : R := m₁ * m₂ * s

/-- Series conductance on the path `0 -- 1 -- 2` with edge weights `m₁` (0-1) and `m₂` (1-2):
eliminating the middle node of the Laplacian yields conductance `m₁ m₂ dinv` between the ends,
where `dinv` inverts `m₁+m₂`. -/
theorem series_conductance {R : Type*} [CommRing R] (m₁ m₂ dinv : R)
    (c : Fin 3 → Fin 3 → R) (h01 : c 0 1 = m₁) (h12 : c 1 2 = m₂) (h02 : c 0 2 = 0) :
    -(MathlibExt.Electrical.elim (MathlibExt.Electrical.lapOf c) 1 dinv 0 2) = m₁ * m₂ * dinv := by
  rw [MathlibExt.Electrical.elim_star_center c 1 dinv (by decide) (by decide) (by decide) h02]
  rw [h01, h12]

/-- Defining relation `m₁ m₂ = μ (m₁ + m₂)`. -/
theorem mu_mul_sum {R : Type*} [CommRing R] (m₁ m₂ s : R) (hs : s * (m₁ + m₂) = 1) :
    mu m₁ m₂ s * (m₁ + m₂) = m₁ * m₂ := by
  unfold mu
  linear_combination (m₁ * m₂) * hs

/-- Dirichlet-principle split of the two-edge quadratic form. -/
theorem dirichlet_split {R : Type*} [CommRing R] (m₁ m₂ s a b : R) (hs : s * (m₁ + m₂) = 1) :
    m₁ * a ^ 2 + m₂ * b ^ 2
      = mu m₁ m₂ s * (a + b) ^ 2 + (m₁ + m₂) * (a - m₂ * s * (a + b)) ^ 2 := by
  unfold mu
  linear_combination (2 * m₂ * a * (a + b) - m₂ ^ 2 * s * (a + b) ^ 2 - m₂ * (a + b) ^ 2) * hs

/-- Law `1/μ = 1/m₁ + 1/m₂`: with inverses `i₁, i₂` of `m₁, m₂`, `μ (i₁ + i₂) = 1`. -/
theorem inv_mu {R : Type*} [CommRing R] (m₁ m₂ s i₁ i₂ : R) (hs : s * (m₁ + m₂) = 1)
    (h₁ : m₁ * i₁ = 1) (h₂ : m₂ * i₂ = 1) : mu m₁ m₂ s * (i₁ + i₂) = 1 := by
  unfold mu
  linear_combination (s * m₂) * h₁ + (s * m₁) * h₂ + hs

/-- Non-commutative parallel-sum identity (any ring, so `q`-deformed weights): with two-sided
inverses, `(m₂ s m₁)(i₁ + i₂) = 1`; the series law needs no commutativity. -/
theorem parallel_sum {R : Type*} [Ring R] (m₁ m₂ s i₁ i₂ : R)
    (hs : s * (m₁ + m₂) = 1)
    (h₁ : m₁ * i₁ = 1) (h₁' : i₁ * m₁ = 1) (h₂ : m₂ * i₂ = 1) :
    (m₂ * s * m₁) * (i₁ + i₂) = 1 := by
  have e : i₁ + i₂ = i₁ * (m₁ + m₂) * i₂ := by
    rw [mul_add, add_mul, h₁', one_mul, mul_assoc i₁ m₂ i₂, h₂, mul_one, add_comm]
  rw [e]
  calc m₂ * s * m₁ * (i₁ * (m₁ + m₂) * i₂)
      = m₂ * s * (m₁ * i₁) * (m₁ + m₂) * i₂ := by simp only [mul_assoc]
    _ = 1 := by
      rw [h₁, mul_one, mul_assoc m₂, hs, mul_one, h₂]

/-- Conditional premise: the kinetic form of the two-body pair is the Dirichlet energy of the
strand-pair network with inertias as edge weights. -/
class InertiaIsEdgeWeight (R : Type*) [CommRing R] (m₁ m₂ : R) (T : R → R → R) : Prop where
  form : ∀ a b : R, T a b = m₁ * a ^ 2 + m₂ * b ^ 2

theorem relative_inertia {R : Type*} [CommRing R] {m₁ m₂ s : R} {T : R → R → R}
    [InertiaIsEdgeWeight R m₁ m₂ T] (hs : s * (m₁ + m₂) = 1) (a b : R) :
    T a b = mu m₁ m₂ s * (a + b) ^ 2 + (m₁ + m₂) * (a - m₂ * s * (a + b)) ^ 2 := by
  have := InertiaIsEdgeWeight.form (T := T) (m₁ := m₁) (m₂ := m₂) a b
  rw [this, dirichlet_split m₁ m₂ s a b hs]

end QOU.Observations.ReducedMassFromNetwork
