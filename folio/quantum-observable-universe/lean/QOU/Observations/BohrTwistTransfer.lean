import QOU.Observations.BohrFrequencyRule
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.NormNum

/-!
# QOU.Observations.BohrTwistTransfer — a conserved twist does not fix the photon energy

Bean `qou-gle4`. In the Bohr model the kinetic coefficient of level `n` is the full-twist exponent `n²`,
and the energy is `−κ²/(4τn²)`. Give the photon strands of its own and let `T` be a central element that
reads the full twist of atom and photon together.

* `twist_transfer`: if `T` reads `t ^ (m²) · p₀` before and `t ^ (n²) · p` after, where `p` collects the twist of
  the photon and its linking with the atom, then `t ^ (n²) p = t ^ (m²) p₀` wherever the amplitude is
  not annihilated by a nonzero scalar. So conservation of this reading needs no premise, and what the
  photon carries is the exponent `m² − n²` (`twist_exponent`);
* `twist_collision`: a photon energy that depends only on `m² − n²` and obeys Rydberg's formula forces
  `2925 κ² = 0`. The transitions `4 → 1` and `8 → 7` both have `m² − n² = 15`;
* `no_energy_from_twist`: over a domain of characteristic zero no such energy exists for `κ ≠ 0`.

So the conserved twist cannot replace the premise that energy is conserved. What the photon energy needs
besides the transferred exponent is one more label, for example the final level. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.BohrTwistTransfer

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A central reading takes the same value before and after a transition. -/
theorem twist_transfer {T Pi Pf : A} {t p₀ p : R} {m n : ℕ} (hT : ∀ x : A, x * T = T * x)
    (hi : T * Pi = (t ^ m ^ 2 * p₀) • Pi) (hf : Pf * T = (t ^ n ^ 2 * p) • Pf) (S : A)
    (hne : ∀ c : R, c • (Pf * S * Pi) = 0 → c = 0) : t ^ n ^ 2 * p = t ^ m ^ 2 * p₀ :=
  sub_eq_zero.mp (hne _ (BohrFrequencyRule.conserved_transition (hT S) hi hf))

/-- With an invertible `t`, the photon carries the exponent `m² − n²`. -/
theorem twist_exponent {t p₀ p : R} {m n : ℕ} (ht : IsUnit t) (hmn : n ≤ m)
    (h : t ^ n ^ 2 * p = t ^ m ^ 2 * p₀) : p = t ^ (m ^ 2 - n ^ 2) * p₀ := by
  refine (ht.pow (n ^ 2)).mul_left_cancel ?_
  rw [h, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' (Nat.pow_le_pow_left hmn 2)]

/-- `4 → 1` and `8 → 7` transfer the same exponent, and their Rydberg energies differ. -/
theorem twist_collision {τ κ : R} (F : ℕ → R)
    (hF : ∀ m n : ℕ, 1 ≤ n → n < m →
      4 * τ * (m : R) ^ 2 * (n : R) ^ 2 * F (m ^ 2 - n ^ 2) = κ ^ 2 * ((m : R) ^ 2 - (n : R) ^ 2)) :
    2925 * κ ^ 2 = 0 := by
  have h1 := hF 4 1 (by norm_num) (by norm_num)
  have h2 := hF 8 7 (by norm_num) (by norm_num)
  norm_num at h1 h2
  linear_combination h2 - 196 * h1

/-- Over a domain of characteristic zero, no function of the transferred exponent is the photon energy. -/
theorem no_energy_from_twist {D : Type*} [CommRing D] [NoZeroDivisors D] [CharZero D] {τ κ : D}
    (hκ : κ ≠ 0) :
    ¬ ∃ F : ℕ → D, ∀ m n : ℕ, 1 ≤ n → n < m →
      4 * τ * (m : D) ^ 2 * (n : D) ^ 2 * F (m ^ 2 - n ^ 2) =
        κ ^ 2 * ((m : D) ^ 2 - (n : D) ^ 2) := by
  rintro ⟨F, hF⟩
  rcases mul_eq_zero.mp (twist_collision F hF) with h | h
  · exact absurd h (by exact_mod_cast (by norm_num : (2925 : ℕ) ≠ 0))
  · exact hκ (pow_eq_zero_iff (two_ne_zero) |>.mp h)

end QOU.Observations.BohrTwistTransfer
