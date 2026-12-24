import QOU.FluidDynamics.TwistedQuantumPressure
import Mathlib.Algebra.BigOperators.Fin

/-!
# The photon vertex of the twisted Laplacian and its Ward identity

Ref: [leitner2026] `prop:twisted-discrete-quantum-pressure` (the twisted Laplacian `tlap`).

A charge `Q` moving on a weighted graph sees a photon through the twist
`U_AB = 1 + Q t θ_AB + Q² t² η_AB` to second order in `t`, where `θ` is the edge phase and `η` its
divided square, `2 η = θ²`. No fraction and no field is used: everything holds over a commutative
ring.

* `tlap_expand`: the twisted Laplacian is the untwisted one, plus `Q t` times the one-photon vertex
  `vtx κ θ`, plus `Q² t²` times the two-photon vertex `vtx κ η`.
* `tlap_neutral`: charge zero has no photon vertex. `tlap_pair`: two strands that move together
  couple through the sum of their charges.
* `ward_one`, `ward_two`: for a pure gauge phase `θ_AB = g_A − g_B` the two vertices are the first
  and second commutators of the Laplacian with multiplication by `g`.
* `card_mul_shift`: for the state at rest, the second-order shift `e` of the eigenvalue satisfies
  `2 |V| e = shift κ θ ψ`, where `ψ` is the first-order response. Both vertices enter.
* `shift_gauge`: `shift` does not change under `θ ↦ θ + dg`, `ψ ↦ ψ + g`.
* `shift_pure_gauge`: a pure gauge phase gives no shift.
* `contact_not_gauge_invariant`: the two-photon term alone is not gauge invariant. So an average of
  the squared phase on an edge does not by itself give a shift of the squared mass.
* `shift_charge`: the shift is proportional to `Q²`.

Not claimed: a value of the phase or of the shift, or that a pion is this two-strand state.
-/

namespace QOU.FluidDynamics.PhotonVertexWard

open Finset QOU.FluidDynamics.DiscreteQuantumPressure QOU.FluidDynamics.TwistedQuantumPressure

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V]

/-- The photon vertex with edge phase `θ`: `(V_θ a)_A = Σ_B κ_AB θ_AB a_B`. -/
def vtx (κ θ : V → V → K) (a : V → K) (A : V) : K := ∑ B, κ A B * θ A B * a B

/-- The phase of a pure gauge field, `(dg)_AB = g_A − g_B`. -/
def dg (g : V → K) (A B : V) : K := g A - g B

/-- The twist of a charge `Q` to second order in `t`. -/
def twist (Q t : K) (θ η : V → V → K) (A B : V) : K := 1 + Q * t * θ A B + Q ^ 2 * t ^ 2 * η A B

/-- **The photon vertices.** One-photon and two-photon parts of the twisted Laplacian. -/
theorem tlap_expand (κ θ η : V → V → K) (Q t : K) (a : V → K) (A : V) :
    tlap κ (twist Q t θ η) a A
      = lap κ a A + Q * t * vtx κ θ a A + Q ^ 2 * t ^ 2 * vtx κ η a A := by
  simp only [tlap, lap, vtx, twist, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun B _ => by ring

/-- A neutral state has no photon vertex. -/
theorem tlap_neutral (κ θ η : V → V → K) (t : K) (a : V → K) (A : V) :
    tlap κ (twist 0 t θ η) a A = lap κ a A := by
  rw [tlap_expand]; ring

/-- Two strands that move together couple through the sum of their charges, up to order `t³`. -/
theorem tlap_pair (κ θ η : V → V → K) (Q₁ Q₂ t : K) (ht : t ^ 3 = 0)
    (hη : ∀ A B, 2 * η A B = θ A B ^ 2) (a : V → K) (A : V) :
    tlap κ (fun A B => twist Q₁ t θ η A B * twist Q₂ t θ η A B) a A
      = tlap κ (twist (Q₁ + Q₂) t θ η) a A := by
  refine sum_congr rfl fun B _ => ?_
  simp only [twist]
  linear_combination (-(κ A B * a B * Q₁ * Q₂ * t ^ 2)) * hη A B
    + κ A B * a B * (Q₁ * Q₂ ^ 2 * θ A B * η A B + Q₁ ^ 2 * Q₂ * θ A B * η A B
      + Q₁ ^ 2 * Q₂ ^ 2 * t * η A B ^ 2) * ht

/-- **Ward identity, one photon.** -/
theorem ward_one (κ : V → V → K) (g a : V → K) (A : V) :
    vtx κ (dg g) a A = g A * lap κ a A - lap κ (fun B => g B * a B) A := by
  simp only [vtx, lap, dg, mul_sum, ← sum_sub_distrib]
  exact sum_congr rfl fun B _ => by ring

/-- **Ward identity, two photons.** -/
theorem ward_two (κ : V → V → K) (g a : V → K) (A : V) :
    vtx κ (fun A B => dg g A B ^ 2) a A
      = g A ^ 2 * lap κ a A - 2 * (g A * lap κ (fun B => g B * a B) A)
        + lap κ (fun B => g B ^ 2 * a B) A := by
  simp only [vtx, lap, dg, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
  exact sum_congr rfl fun B _ => by ring

/-- Twice the total second-order shift of the state at rest: the two-photon term plus the
one-photon term acting on the first-order response `ψ`. -/
def shift (κ θ : V → V → K) (ψ : V → K) : K :=
  ∑ A, (vtx κ (fun A B => θ A B ^ 2) (fun _ => 1) A + 2 * vtx κ θ ψ A)

/-- A symmetric weight makes the total of a Laplacian vanish. -/
theorem sum_lap (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (a : V → K) :
    ∑ A, lap κ a A = 0 := by
  simp only [lap, mul_sub, sum_sub_distrib]
  rw [sub_eq_zero, sum_comm]
  exact sum_congr rfl fun B _ => sum_congr rfl fun A _ => by rw [hκ]

/-- **The shift of the eigenvalue at rest.** If `1 + tψ + t²χ` is stationary to second order with
eigenvalue `t² e`, then `2 |V| e = shift κ θ ψ`. -/
theorem card_mul_shift (κ θ η : V → V → K) (hκ : ∀ A B, κ A B = κ B A)
    (hη : ∀ A B, 2 * η A B = θ A B ^ 2) (ψ χ : V → K) (e : K)
    (h : ∀ A, lap κ χ A + vtx κ θ ψ A + vtx κ η (fun _ => 1) A = e) :
    2 * ((Fintype.card V : K) * e) = shift κ θ ψ := by
  have h1 : ∑ A : V, (lap κ χ A + vtx κ θ ψ A + vtx κ η (fun _ => 1) A) = Fintype.card V * e := by
    rw [sum_congr rfl fun A _ => h A]; simp
  have h2 : ∀ A, 2 * vtx κ η (fun _ => 1) A = vtx κ (fun A B => θ A B ^ 2) (fun _ => 1) A := by
    intro A
    simp only [vtx, mul_sum]
    exact sum_congr rfl fun B _ => by linear_combination κ A B * hη A B
  rw [← h1, sum_add_distrib, sum_add_distrib, sum_lap κ hκ]
  simp only [shift, sum_add_distrib, ← h2, ← mul_sum]
  ring

/-- **Gauge invariance of the shift.** The response `ψ` of the state at rest solves
`Δψ = −V_θ 1`. -/
theorem shift_gauge (κ θ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (ψ g : V → K)
    (hψ : ∀ A, lap κ ψ A = -vtx κ θ (fun _ => 1) A) :
    shift κ (fun A B => θ A B + dg g A B) (fun A => ψ A + g A) = shift κ θ ψ := by
  have e1 : ∑ A, lap κ (fun B => g B * ψ B) A = 0 := sum_lap κ hκ _
  have e2 : ∑ A, lap κ (fun B => g B ^ 2) A = 0 := sum_lap κ hκ _
  have key : ∀ A, vtx κ (fun A B => (θ A B + dg g A B) ^ 2) (fun _ => 1) A
        + 2 * vtx κ (fun A B => θ A B + dg g A B) (fun A => ψ A + g A) A
      = vtx κ (fun A B => θ A B ^ 2) (fun _ => 1) A + 2 * vtx κ θ ψ A
        - 2 * lap κ (fun B => g B * ψ B) A - lap κ (fun B => g B ^ 2) A := by
    intro A
    have h3 : vtx κ (fun A B => (θ A B + dg g A B) ^ 2) (fun _ => 1) A
        + 2 * vtx κ (fun A B => θ A B + dg g A B) (fun A => ψ A + g A) A
      = vtx κ (fun A B => θ A B ^ 2) (fun _ => 1) A + 2 * vtx κ θ ψ A
        - 2 * lap κ (fun B => g B * ψ B) A - lap κ (fun B => g B ^ 2) A
        + 2 * g A * (lap κ ψ A + vtx κ θ (fun _ => 1) A) := by
      simp only [vtx, lap, dg, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
      exact sum_congr rfl fun B _ => by ring
    rw [h3, hψ A]; ring
  simp only [shift]
  rw [sum_congr rfl fun A _ => key A, sum_sub_distrib, sum_sub_distrib, ← mul_sum, e1, e2]
  ring

/-- **A pure gauge phase shifts nothing.** -/
theorem shift_pure_gauge (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (g : V → K) :
    shift κ (dg g) g = 0 := by
  have h := shift_gauge κ (fun _ _ => 0) hκ (fun _ => 0) g (fun A => by simp [lap, vtx])
  simpa [shift, vtx] using h

/-- The shift is proportional to the square of the charge. -/
theorem shift_charge (κ θ : V → V → K) (ψ : V → K) (Q : K) :
    shift κ (fun A B => Q * θ A B) (fun A => Q * ψ A) = Q ^ 2 * shift κ θ ψ := by
  simp only [shift, vtx, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun A _ => sum_congr rfl fun B _ => by ring

/-- **The two-photon term alone is not gauge invariant.** On one edge with weight one, a pure gauge
phase has two-photon term `2`, although its shift is `0`. -/
theorem contact_not_gauge_invariant :
    ∃ g : Fin 2 → ℤ, ∑ A, vtx (fun _ _ => 1) (fun A B => dg g A B ^ 2) (fun _ => 1) A = 2 ∧
      shift (fun _ _ => 1) (dg g) g = 0 :=
  ⟨fun A => if A = 0 then 1 else 0, by simp [vtx, dg, Fin.sum_univ_two], shift_pure_gauge _ (fun _ _ => rfl) _⟩

end QOU.FluidDynamics.PhotonVertexWard
