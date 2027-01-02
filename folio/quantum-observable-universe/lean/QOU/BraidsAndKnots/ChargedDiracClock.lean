import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# A charge in the Dirac clock generator

* `charge_letter_sq`: in any ring, let `Γ` and `X` be two anticommuting letters with `Γ² = X² = 1`,
  and let `D` and `c` commute with both, and `c` with `D`. Then `(D Γ + c X)² = D² + c²`:
  one more Clifford letter adds `c²` to the square with no cross term. This is how a charge can enter
  the clock generator `𝒟 = 𝒜 + 1` and keep `𝒟_x² = 𝒟² + c²`.
* `commuting_term_cross`: a term `C` that commutes with `D` gives the cross term `2 D C`, which vanishes
  only if `D C = 0` when `2` is not a zero divisor. So a charge term without cross term cannot commute
  with the operator. (Whether right multiplication by `ι(a)` commutes with the categorical Dirac
  operator is not settled here: that operator contains the connection, which obeys a Leibniz rule.)
* `meeting_exponent`: with additive charges and exponent `k x²` per object, the meeting exponent
  `k (x + y)² − k x² − k y²` is `2 k x y`.
No `sorry`.
-/

namespace QOU.BraidsAndKnots.ChargedDiracClock

variable {A : Type*} [Ring A]

theorem charge_letter_sq (D c G X : A) (hG : G * G = 1) (hX : X * X = 1)
    (hGX : G * X = -(X * G)) (hDG : D * G = G * D) (hDX : D * X = X * D)
    (hcG : c * G = G * c) (hcX : c * X = X * c) (hcD : c * D = D * c) :
    (D * G + c * X) * (D * G + c * X) = D * D + c * c := by
  have e1 : D * G * (D * G) = D * D := by
    rw [mul_assoc, ← mul_assoc G D G, ← hDG, mul_assoc D G G, hG, mul_one]
  have e2 : c * X * (c * X) = c * c := by
    rw [mul_assoc, ← mul_assoc X c X, ← hcX, mul_assoc c X X, hX, mul_one]
  have e3 : D * G * (c * X) + c * X * (D * G) = 0 := by
    have a1 : D * G * (c * X) = D * c * (G * X) := by
      rw [mul_assoc, ← mul_assoc G c X, ← hcG, mul_assoc c G X, ← mul_assoc]
    have a2 : c * X * (D * G) = D * c * (X * G) := by
      rw [mul_assoc, ← mul_assoc X D G, ← hDX, mul_assoc D X G, ← mul_assoc, hcD]
    rw [a1, a2, hGX, mul_neg, neg_add_cancel]
  calc (D * G + c * X) * (D * G + c * X)
      = D * G * (D * G) + (D * G * (c * X) + c * X * (D * G)) + c * X * (c * X) := by noncomm_ring
    _ = D * D + c * c := by rw [e1, e2, e3, add_zero]

theorem commuting_term_cross (D C : A) (h : D * C = C * D) :
    (D + C) * (D + C) = D * D + 2 * (D * C) + C * C := by
  have : (D + C) * (D + C) = D * D + (D * C + C * D) + C * C := by noncomm_ring
  rw [this, ← h, two_mul]

theorem meeting_exponent {S : Type*} [CommRing S] (k x y : S) :
    k * (x + y) ^ 2 - k * x ^ 2 - k * y ^ 2 = 2 * k * x * y := by ring

end QOU.BraidsAndKnots.ChargedDiracClock
