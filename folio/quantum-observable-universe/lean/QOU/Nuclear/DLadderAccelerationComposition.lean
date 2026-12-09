import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic

/-!
# D-ladder Écalle acceleration — the Borel–Leroy composition collapse

Sibling of `QOU.QBeta.DLadderTwoAdicGrading`. Over any commutative ring `R`, for any
invertible factorial weight `fk : Rˣ` (representing `k! ∈ Rˣ`), the Borel–Leroy acceleration
weight of integer order `s : ℤ` is `w_s(fk) = fk^s`, satisfying `w_{s+t} = w_s · w_t` and
`w_{n • s} = (w_s)^n`, so iterating a fixed-order transform reaches only `ℤ`-multiples of `s`.

-- Ref: [leitner2026] docs/audits/2026-07-17-dladder-ecalle-phib-resummation.md
-/

namespace QOU.QBeta.DLadderAccelerationComposition

variable {R : Type*} [CommRing R]

/-- The Borel–Leroy acceleration weight of integer order `s : ℤ` on an invertible factorial
    base `fk : Rˣ`: `w_s(fk) = fk^s`. -/
def borelLeroyWeight (s : ℤ) (fk : Rˣ) : R := ((fk ^ s : Rˣ) : R)

/-- **Composition adds orders.** -/
theorem borelLeroyWeight_add (fk : Rˣ) (s t : ℤ) :
    borelLeroyWeight (s + t) fk = borelLeroyWeight s fk * borelLeroyWeight t fk := by
  simp only [borelLeroyWeight, zpow_add, Units.val_mul]

/-- **Iteration reaches only `ℤ`-multiples of the base order.** -/
theorem borelLeroyWeight_iterate (fk : Rˣ) (s : ℤ) (n : ℕ) :
    borelLeroyWeight ((n : ℤ) • s) fk = (borelLeroyWeight s fk) ^ n := by
  induction n with
  | zero => simp [borelLeroyWeight]
  | succ m ih =>
      have hstep : ((m + 1 : ℕ) : ℤ) • s = (m : ℤ) • s + s := by
        push_cast; ring
      rw [hstep, borelLeroyWeight_add fk, ih, pow_succ]

/-- **The collapse.** No finite composition of a single fixed-order Borel–Leroy transform reaches
    an order outside the `ℤ`-multiples of the base. -/
theorem no_new_critical_time (s s' : ℤ) (h : ∀ n : ℤ, s' ≠ n * s) (n : ℕ) :
    (n : ℤ) • s ≠ s' := by
  intro he
  exact h (n : ℤ) (by rw [← he, zsmul_eq_mul]; push_cast; ring)

end QOU.QBeta.DLadderAccelerationComposition
