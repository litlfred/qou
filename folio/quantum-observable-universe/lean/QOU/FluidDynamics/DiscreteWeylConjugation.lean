import QOU.FluidDynamics.DiscreteQuantumPressure

/-!
# Discrete Weyl (conformal) conjugation: the quantum pressure is the potential of the conjugated Laplacian

Context: named choice N28 and the quantum pressure of `DiscreteQuantumPressure`. In the continuum,
Santamato (1984) and later authors read the Bohm potential `Q = −(ħ²/2m) Δ√ρ/√ρ` as a Weyl scalar
curvature (`Q = −γ(ħ²/m) R_W`), and the Yamabe conformal Laplacian `−Δ + c R` is covariant under a
conformal rescaling `φ`. This file proves the exact discrete analogue on a weighted graph over any
commutative ring, with no metric, volume or `q₀`.

For an amplitude `a` with `a_A` a unit, put the rescaled weights `w_{AB} = κ_{AB} a_B a_A⁻¹`.

* `lap_conj`: `Δ(a f)_A = a_A · ((Δ_w f)_A − Q_A f_A)` for every `f`, i.e. `a⁻¹ Δ a = Δ_w − Q`.
  The pressure `Q_A(a)` is exactly the zero-order term produced by conjugating the Laplacian with
  the conformal factor `a`, the discrete form of the conformal-Laplacian transformation law.
* `qp_eq_zero_iff`: `Q_A = 0` iff `Δa = 0` at `A` (flat conjugation).
* `lap_eq_neg_qp_mul`: for `f ≡ 1` the identity reads `Δ a = −Q a`, the Bohm stationary balance.

Scope. This proves the covariance statement. Calling `Q` a curvature rests on the identification of
a discrete scalar curvature with this potential, which is a definition here, not a theorem; the
Lichnerowicz step `D² = Δ_w − Q` for a specific discrete Dirac operator is not proved. No physical
claim and no measured value.
-/

namespace QOU.FluidDynamics.DiscreteWeylConjugation

open QOU.FluidDynamics.DiscreteQuantumPressure Finset

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V]

/-- Conformally rescaled edge weights `w_AB = κ_AB a_B a_A⁻¹`. -/
noncomputable def wRescale (κ : V → V → K) (a : V → K) (A B : V) : K :=
  κ A B * (a B * Ring.inverse (a A))

/-- **Conjugation identity.** `Δ(a f)_A = a_A ((Δ_w f)_A − Q_A f_A)`. -/
theorem lap_conj (κ : V → V → K) (a f : V → K) (A : V) (hA : IsUnit (a A)) :
    lap κ (fun B => a B * f B) A =
      a A * (lap (wRescale κ a) f A - qp κ a A * f A) := by
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  have edge : ∀ B, κ A B * (a B * f B - a A * f A) =
      a A * (wRescale κ a A B * (f B - f A)) + f A * (κ A B * (a B - a A)) := by
    intro B; unfold wRescale
    linear_combination (-(κ A B * a B * (f B - f A))) * h1
  have hs : lap κ (fun B => a B * f B) A =
      a A * lap (wRescale κ a) f A + f A * lap κ a A := by
    unfold lap
    rw [Finset.sum_congr rfl fun B _ => edge B, Finset.sum_add_distrib, ← Finset.mul_sum,
      ← Finset.mul_sum]
  unfold qp at *
  rw [hs]
  linear_combination (-(f A * lap κ a A)) * h1

/-- `Q ≡ 0` at `A` iff `Δa = 0` there (flat conjugation), for a unit amplitude. -/
theorem qp_eq_zero_iff (κ : V → V → K) (a : V → K) (A : V) (hA : IsUnit (a A)) :
    qp κ a A = 0 ↔ lap κ a A = 0 := by
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  unfold qp
  constructor
  · intro h
    linear_combination (-(a A)) * h + (-(lap κ a A)) * h1
  · intro h; rw [h]; simp

/-- Bohm balance in conjugation form: for `f ≡ 1`, `Δ a = −Q a`. -/
theorem lap_eq_neg_qp_mul (κ : V → V → K) (a : V → K) (A : V) (hA : IsUnit (a A)) :
    lap κ a A = -(qp κ a A * a A) := by
  have h1 : a A * Ring.inverse (a A) = 1 := Ring.mul_inverse_cancel _ hA
  unfold qp
  linear_combination (-(lap κ a A)) * h1

/-- **The quantum pressure is the potential of the conjugated Laplacian.** For an amplitude `a` with
values in the units:
1. `a⁻¹ Δ (a f) = Δ_w f - Q f`, and `Q = 0` exactly where `Δ a = 0`;
2. for symmetric weights, the form of `d ∘ a` is the form of the connection Laplacian for the measure
   `a²` plus `2 ∑ a² Q f²`. -/
theorem quantum_pressure_conformal_potential (κ : V → V → K) (a f : V → K)
    (ha : ∀ A, IsUnit (a A)) :
    (∀ A, Ring.inverse (a A) * lap κ (fun B => a B * f B) A
        = lap (wRescale κ a) f A - qp κ a A * f A ∧
      (qp κ a A = 0 ↔ lap κ a A = 0)) ∧
    ((∀ A B, κ A B = κ B A) →
      ∑ A, ∑ B, κ A B * (a A * f A - a B * f B) ^ 2
        = ∑ A, ∑ B, κ A B * (a A * a B) * (f A - f B) ^ 2
          + 2 * ∑ A, a A ^ 2 * qp κ a A * f A ^ 2) := by
  refine ⟨fun A => ⟨?_, qp_eq_zero_iff κ a A (ha A)⟩, fun hκ => ?_⟩
  · rw [lap_conj κ a f A (ha A), ← mul_assoc, Ring.inverse_mul_cancel _ (ha A), one_mul]
  have h1 : ∀ A, a A ^ 2 * qp κ a A * f A ^ 2 = ∑ B, κ A B * (a A * (a A - a B)) * f A ^ 2 := by
    intro A
    have h := lap_eq_neg_qp_mul κ a A (ha A)
    have : ∑ B, κ A B * (a A * (a A - a B)) * f A ^ 2 = -(a A * f A ^ 2) * lap κ a A := by
      rw [lap, Finset.mul_sum]
      exact Finset.sum_congr rfl fun B _ => by ring
    rw [this, h]; ring
  have h2 : ∑ A, ∑ B, κ A B * (a B * (a B - a A)) * f B ^ 2
      = ∑ A, ∑ B, κ A B * (a A * (a A - a B)) * f A ^ 2 := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => by rw [hκ B A]
  rw [Finset.sum_congr rfl fun A _ => h1 A, two_mul]
  nth_rewrite 2 [← h2]
  simp only [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => by ring

end QOU.FluidDynamics.DiscreteWeylConjugation
