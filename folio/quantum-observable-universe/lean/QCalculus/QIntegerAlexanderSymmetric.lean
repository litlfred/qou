import QCalculus.QIntegerAlexanderTorus

/-!
# Symmetric `q`-integers and the Alexander polynomials of the `(2, m)` torus links

`framed_q_integer_every_item` adds to `framed_q_integer_torus_alexander` the reading for a unit `q`: the
symmetric `q`-integers, and the symmetry of the Alexander polynomial under `q ↦ q⁻¹`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.QIntegerAlexanderTorus

open Finset

variable {R : Type*} [CommRing R]

/-- The symmetric `q`-integer `[m]_q = q^{m-1} + q^{m-3} + ⋯ + q^{-(m-1)}` of a unit `q`. -/
def symQInt (u : Rˣ) (m : ℕ) : R := ∑ i ∈ range m, ((u ^ ((m : ℤ) - 1 - 2 * i) : Rˣ) : R)

/-- `⟨m + 1⟩_q = q^m [m + 1]_q` for a unit `q`. -/
theorem framedQInt_eq_symQInt (u : Rˣ) (m : ℕ) :
    framedQInt (u : R) (m + 1) = (u : R) ^ m * symQInt u (m + 1) := by
  rw [framedQInt, symQInt, ← sum_range_reflect, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have h : i ≤ m := Nat.lt_succ_iff.1 (mem_range.1 hi)
  rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_natCast,
    ← zpow_add]
  congr 2
  push_cast [show m + 1 - 1 - i = m - i by omega, Nat.cast_sub h]
  ring

/-- **`prop:framed-q-integer-torus-alexander`, every item.** Items 1 to 4 for every `q` in a commutative
ring, and the reading for a unit `q`: `⟨m⟩_q = q^{m-1} [m]_q` for the symmetric `q`-integer,
`q^n ([n+1]_q - [n]_q) = Δ_{2n+1}(q)`, and `Δ_{2n+1}(q) = q^{2n} Δ_{2n+1}(q⁻¹)`. -/
theorem framed_q_integer_every_item :
    (∀ q : R,
      (∀ n, framedQInt q (n + 1) - q * framedQInt q n = alexanderTorus2 q (2 * n + 1)) ∧
      ((∀ m, (1 + q) * alexanderTorus2 q m = 1 - (-q) ^ m) ∧
        ∀ n, (1 + q) * alexanderTorus2 q (2 * n + 1) = 1 + q ^ (2 * n + 1) ∧
          (1 + q) * (framedQInt q (n + 1) - q * framedQInt q n) = 1 + q ^ (2 * n + 1)) ∧
      (∀ n, ∑ j ∈ range (2 * n + 1), (-1 : R) ^ j * q ^ (2 * n - j) = alexanderTorus2 q (2 * n + 1)) ∧
      (framedQInt q 2 - q * framedQInt q 1 = 1 - q + q ^ 2 ∧
        framedQInt q 3 - q * framedQInt q 2 = 1 - q + q ^ 2 - q ^ 3 + q ^ 4) ∧
      ∀ n, framedQInt q (n + 1) = q * framedQInt q n ↔ alexanderTorus2 q (2 * n + 1) = 0) ∧
    ∀ u : Rˣ,
      (∀ m, framedQInt (u : R) (m + 1) = (u : R) ^ m * symQInt u (m + 1)) ∧
      (∀ n, (u : R) ^ n * (symQInt u (n + 1) - symQInt u n) = alexanderTorus2 (u : R) (2 * n + 1)) ∧
      ∀ n, alexanderTorus2 (u : R) (2 * n + 1) =
        (u : R) ^ (2 * n) * alexanderTorus2 ((u⁻¹ : Rˣ) : R) (2 * n + 1) := by
  refine ⟨framed_q_integer_torus_alexander, fun u => ⟨framedQInt_eq_symQInt u, fun n => ?_, fun n => ?_⟩⟩
  · rw [← framedQInt_sub_eq_alexanderTorus2, framedQInt_eq_symQInt]
    rcases n with _ | n
    · simp [symQInt]
    · rw [framedQInt_eq_symQInt]; ring
  · rw [← (framed_q_integer_torus_alexander (u : R)).2.2.1 n, alexanderTorus2, mul_sum]
    refine sum_congr rfl fun j hj => ?_
    have h : j ≤ 2 * n := Nat.lt_succ_iff.1 (mem_range.1 hj)
    have e : (u : R) ^ (2 * n) = (u : R) ^ (2 * n - j) * (u : R) ^ j := by rw [← pow_add, Nat.sub_add_cancel h]
    rw [e, neg_pow ((u⁻¹ : Rˣ) : R), mul_mul_mul_comm, mul_comm ((u : R) ^ j), mul_assoc,
      ← mul_pow, Units.inv_mul, one_pow, mul_one, mul_comm]

end QOU.BraidsAndKnots.QIntegerAlexanderTorus
