import QOU.FluidDynamics.DiscreteWeylConjugation

/-!
# Discrete Lichnerowicz identity: `D*D = ∇*∇ + Q`

Context: named choice N28; owner request 2026-12-05 to prove the discrete Dirac statement
"`D² = Δ_w − Q`" (the Dirac operator squares to the conformal Laplacian). Setting: a finite
weighted graph with symmetric weights `κ` over a commutative ring `K`, and an amplitude `a`
with every `a_A` a unit.

Assertion. Let `D = d ∘ (a ·)` be the edge-difference of the amplitude-weighted function, and
let `∇` be the connection of the rescaled graph with measure `a²`. Their Dirichlet forms are
  `E_D(f)  = Σ_{A,B} κ_AB (a_A f_A − a_B f_B)²`   (the form of `D*D`, measure `1`),
  `E_∇(f)  = Σ_{A,B} κ_AB a_A a_B (f_A − f_B)²`    (the form of `∇*∇`, measure `a²`).
Then `E_D(f) = E_∇(f) + 2 Σ_A a_A² Q_A f_A²` (`lichnerowicz`), with `Q` the discrete quantum
pressure. This is the discrete counterpart of Lichnerowicz's `D² = ∇*∇ + R/4`, with `Q`
in the place of the curvature term; it is the quadratic-form version of
`lap_conj` (`a⁻¹ Δ a = Δ_w − Q`). With `f ≡ 1` it reduces to the Fisher identity
`two_mul_sum_sq_qp`. It holds for every graph and amplitude, so there is no anomaly.

Scope. This proves the Lichnerowicz identity for the Dirac-type operator `d ∘ a` on the
function sector. The full spinor Dirac operator (grading, Clifford action, `D = d + d*` on
`C⁰ ⊕ C¹`) and an identification of `Q` with a discrete *scalar curvature* are not proved. No
physical claim, no measured value.
-/

namespace QOU.FluidDynamics.DiscreteLichnerowicz

open QOU.FluidDynamics.DiscreteQuantumPressure Finset

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V]

/-- Dirichlet form of `D = d ∘ a`. -/
def formD (κ : V → V → K) (a f : V → K) : K :=
  ∑ A, ∑ B, κ A B * (a A * f A - a B * f B) ^ 2

/-- Dirichlet form of the rescaled connection `∇` (measure `a²`). -/
def formNabla (κ : V → V → K) (a f : V → K) : K :=
  ∑ A, ∑ B, κ A B * a A * a B * (f A - f B) ^ 2

/-- Pointwise: `κ (a_A f_A − a_B f_B)² − κ a_A a_B (f_A − f_B)² = κ (a_A − a_B)(a_A f_A² − a_B f_B²)`. -/
theorem edge_diff (κab aA aB fA fB : K) :
    κab * (aA * fA - aB * fB) ^ 2 - κab * aA * aB * (fA - fB) ^ 2 =
      κab * (aA - aB) * (aA * fA ^ 2 - aB * fB ^ 2) := by ring

/-- **Discrete Lichnerowicz identity.** `E_D(f) = E_∇(f) + 2 Σ_A a_A² Q_A f_A²`. -/
theorem lichnerowicz (κ : V → V → K) (hsym : ∀ A B, κ A B = κ B A) (a f : V → K)
    (ha : ∀ A, IsUnit (a A)) :
    formD κ a f = formNabla κ a f + 2 * ∑ A, a A ^ 2 * qp κ a A * f A ^ 2 := by
  have step : formD κ a f - formNabla κ a f =
      ∑ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2 - a B * f B ^ 2) := by
    unfold formD formNabla
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun A _ => ?_
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun B _ => edge_diff _ _ _ _ _
  have split : ∑ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2 - a B * f B ^ 2) =
      ∑ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2) -
        ∑ A, ∑ B, κ A B * (a A - a B) * (a B * f B ^ 2) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun A _ => ?_
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun B _ => by ring
  have swap : ∑ A, ∑ B, κ A B * (a A - a B) * (a B * f B ^ 2) =
      -∑ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2) := by
    rw [Finset.sum_comm, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun A _ => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun B _ => ?_
    rw [hsym B A]; ring
  have row : ∀ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2) =
      -(a A * f A ^ 2 * lap κ a A) := by
    intro A; unfold lap
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun B _ => ?_
    ring
  have hq : ∀ A, a A ^ 2 * qp κ a A * f A ^ 2 = -(a A * f A ^ 2 * lap κ a A) := by
    intro A
    have h := QOU.FluidDynamics.DiscreteWeylConjugation.lap_eq_neg_qp_mul κ a A (ha A)
    rw [h]; ring
  have hA : ∑ A, ∑ B, κ A B * (a A - a B) * (a A * f A ^ 2) =
      ∑ A, a A ^ 2 * qp κ a A * f A ^ 2 :=
    Finset.sum_congr rfl fun A _ => by rw [row, hq]
  have h2 : formD κ a f - formNabla κ a f = 2 * ∑ A, a A ^ 2 * qp κ a A * f A ^ 2 := by
    rw [step, split, swap, hA]; ring
  linear_combination h2

end QOU.FluidDynamics.DiscreteLichnerowicz
