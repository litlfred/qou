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

end QOU.FluidDynamics.DiscreteWeylConjugation
