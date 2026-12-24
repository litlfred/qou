import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.EqZeroOfCube

/-!
# eq of commute of norm lt

Commuting idempotents at distance below one are equal.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `eq_of_commute_of_norm_lt`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

omit [Nontrivial 𝓡] in
/-- Commuting idempotents at distance below one are equal. -/
theorem eq_of_commute_of_norm_lt {P Q : 𝓡} (hP : P * P = P) (hQ : Q * Q = Q) (hc : P * Q = Q * P)
    (h : ‖P - Q‖ < 1) : P = Q := by
  refine sub_eq_zero.1 (eq_zero_of_cube ?_ h)
  have h1 : (P - Q) * (P - Q) = P + Q - 2 • (P * Q) := by
    rw [sub_mul, mul_sub, mul_sub, hP, hQ, ← hc]; abel
  have h2 : P * (P * Q) = P * Q := by rw [← mul_assoc, hP]
  have h3 : Q * (P * Q) = P * Q := by rw [hc, ← mul_assoc, hQ]
  have h4 : P * Q * P = P * Q := by rw [mul_assoc, ← hc, h2]
  have h5 : P * Q * Q = P * Q := by rw [mul_assoc, hQ]
  rw [h1]
  simp only [sub_mul, add_mul, mul_sub, smul_mul_assoc, hP, hQ, h4, h5, ← hc]
  abel

end QOU.InformationTheory
