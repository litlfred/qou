import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# QOU.Observations.BohrFrequencyRule — the frequency rule as conservation of energy

Bean `qou-gle4`. Operators are elements of an algebra `A` over a commutative ring `R`, and states are
read through elements `P` with `T P = E P` or `P T = E P` (spectral projections, for example).

* `conserved_transition`: if `S` commutes with `T`, then `(E_f − E_i) · P_f S P_i = 0`;
* `frequency_rule`: let the total energy be `H + K`, atom and photon, with `H` and the photon elements
  commuting and `K` and the atom elements commuting. If `S` conserves `H + K`, then between `(m, no photon)` and
  `(n, one photon of energy w)` one has `(E_n + w − E_m) · amplitude = 0`. So `w = E_m − E_n` wherever
  the amplitude is not annihilated by a nonzero scalar (`photon_energy`);
* `rydberg`: with the Coulomb levels `4 τ n² E_n = −κ²` this is `4 τ m² n² w = κ² (m² − n²)`;
* `central_no_transition`: an element that commutes with the operator reading the level cannot change
  the level. The full twist is central in the braid algebra on its strands. So if the level is read by
  the full twist, no word on those strands, the photon word included, joins two levels.

What stays assumed: the transition conserves the total energy, and the photon energy adds to that of
the atom. The last result says that the photon word acting on the strands of the atom is not by
itself the emission operator. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.BohrFrequencyRule

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- A conserved quantity: `(E_f − E_i) · P_f S P_i = 0`. -/
theorem conserved_transition {T S Pi Pf : A} {Ei Ef : R} (hS : S * T = T * S)
    (hi : T * Pi = Ei • Pi) (hf : Pf * T = Ef • Pf) : (Ef - Ei) • (Pf * S * Pi) = 0 := by
  have h1 : Pf * T * S * Pi = Ef • (Pf * S * Pi) := by
    rw [hf, smul_mul_assoc, smul_mul_assoc]
  have h2 : Pf * T * S * Pi = Ei • (Pf * S * Pi) := by
    rw [mul_assoc Pf, ← hS, mul_assoc, mul_assoc, hi, mul_smul_comm, mul_smul_comm, ← mul_assoc]
  rw [sub_smul, ← h1, ← h2, sub_self]

variable {H K S a a' v f : A} {Em En w : R}

/-- **The frequency rule.** `a`, `a'` read the atom at levels `m`, `n`; `v` is the state with no photon and
`f` reads one photon of energy `w`. -/
theorem frequency_rule (hS : S * (H + K) = (H + K) * S)
    (ha : H * a = Em • a) (hv : K * v = 0) (hKa : K * a = a * K)
    (ha' : a' * H = En • a') (hf : f * K = w • f) (hHf : f * H = H * f) :
    (En + w - Em) • (a' * f * S * (a * v)) = 0 := by
  refine conserved_transition hS ?_ ?_
  · rw [add_mul, ← mul_assoc, ha, ← mul_assoc, hKa, mul_assoc, hv, mul_zero, add_zero,
      smul_mul_assoc]
  · rw [mul_add, mul_assoc a' f H, hHf, ← mul_assoc, ha', mul_assoc a' f K, hf, smul_mul_assoc,
      mul_smul_comm, add_smul]

/-- The photon carries `E_m − E_n` whenever only zero kills the amplitude. -/
theorem photon_energy (h : (En + w - Em) • (a' * f * S * (a * v)) = 0)
    (hne : ∀ c : R, c • (a' * f * S * (a * v)) = 0 → c = 0) : w = Em - En := by
  linear_combination hne _ h

/-- **Rydberg's formula**, cleared of denominators. -/
theorem rydberg {τ κ : R} {m n : ℕ} (hm : 4 * τ * (m : R) ^ 2 * Em = -κ ^ 2)
    (hn : 4 * τ * (n : R) ^ 2 * En = -κ ^ 2) (hw : w = Em - En) :
    4 * τ * (m : R) ^ 2 * (n : R) ^ 2 * w = κ ^ 2 * ((m : R) ^ 2 - (n : R) ^ 2) := by
  rw [hw]; linear_combination (n : R) ^ 2 * hm - (m : R) ^ 2 * hn

/-- **No transition from words on the strands of the atom.** If `Z` commutes with `S`, `S` does not
join two readings of `Z` whose difference is not a zero divisor on the amplitude. -/
theorem central_no_transition {Z Pi Pf : A} {zi zf : R} (hZ : ∀ x : A, x * Z = Z * x)
    (hi : Z * Pi = zi • Pi) (hf : Pf * Z = zf • Pf)
    (hne : ∀ x : A, (zf - zi) • x = 0 → x = 0) (S : A) : Pf * S * Pi = 0 :=
  hne _ (conserved_transition (hZ S) hi hf)

end QOU.Observations.BohrFrequencyRule
