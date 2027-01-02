import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Algebra.Module.NatInt
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The duration of a meeting of two charges: what the conditions leave

Exact steps. No measured value, no physical constant and no value of a duration appears.

* `orbit_action`: on a circular orbit in a potential `α / r` the potential times the period is the
  full angle times the angular momentum. The strength `α` is gone.
* `energy_bilinear`, `one_duration`, `same_duration`: if the energies add when charges are put together, and energy
  times duration is the exponent `m n k`, then the duration is the same for all charges that are not zero.
* `every_duration_allowed`: every invertible number is allowed as this duration.
* `whole_turn_defect`: with the exponent `(m + n) ^ 2 k` of the whole turn of a pair instead of that of
  the meeting, the energies do not add.
* `thermal_period`: if a meeting takes one thermal period `2 l`, the logarithm `l` cancels.
* `cone_scale`: the causal cone is homogeneous, so it fixes a ratio and no duration.
-/

namespace QOU.Electromagnetism.DurationOfMeeting

/-- **The classical orbit forgets the strength.** `W` potential, `T` period, `P` full angle, `m v`
momentum, `r` radius: `W r = α`, `T v = P r` and the balance of forces `m v ^ 2 r = α` give
`W T = P (m v r)`. -/
theorem orbit_action {R : Type*} [CommRing R] [IsDomain R] {W T P m v r α : R} (hr : r ≠ 0)
    (hv : v ≠ 0) (hW : W * r = α) (hT : T * v = P * r) (hF : m * v ^ 2 * r = α) :
    W * T = P * (m * v * r) := by
  apply mul_right_cancel₀ (mul_ne_zero hr hv)
  linear_combination T * v * hW + α * hT - P * r * hF

/-- Energies that add in both charges are a multiple of the product of the charges. -/
theorem energy_bilinear {R : Type*} [CommRing R] (w : ℤ →+ ℤ →+ R) (m n : ℤ) :
    w m n = (m : R) * (n : R) * w 1 1 := by
  have h1 : w m n = m • w 1 n := by
    have := congrArg (fun g : ℤ →+ R => g n) (map_zsmul w m 1)
    simpa using this
  have h2 : w 1 n = n • w 1 1 := by simpa using map_zsmul (w 1) n 1
  rw [h1, h2, zsmul_eq_mul, zsmul_eq_mul, mul_assoc]

/-- **One duration for all charges.** -/
theorem one_duration {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (w : ℤ →+ ℤ →+ R)
    (t : ℤ → ℤ → R) (k : R) (h : ∀ m n, w m n * t m n = (m : R) * (n : R) * k) {m n : ℤ}
    (hm : m ≠ 0) (hn : n ≠ 0) : w 1 1 * t m n = k := by
  have hmn : (m : R) * (n : R) ≠ 0 := mul_ne_zero (Int.cast_ne_zero.mpr hm) (Int.cast_ne_zero.mpr hn)
  apply mul_left_cancel₀ hmn
  rw [← h m n, energy_bilinear w m n]; ring

/-- The duration is the same for any two pairs of charges, if the meeting is not trivial. -/
theorem same_duration {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (w : ℤ →+ ℤ →+ R)
    (t : ℤ → ℤ → R) {k : R} (hk : k ≠ 0) (h : ∀ m n, w m n * t m n = (m : R) * (n : R) * k)
    {m n m' n' : ℤ} (hm : m ≠ 0) (hn : n ≠ 0) (hm' : m' ≠ 0) (hn' : n' ≠ 0) :
    t m n = t m' n' := by
  have e := one_duration w t k h hm hn
  have e' := one_duration w t k h hm' hn'
  have hw : w 1 1 ≠ 0 := fun h0 => hk (by rw [← e, h0, zero_mul])
  exact mul_left_cancel₀ hw (e.trans e'.symm)

/-- **Every duration is allowed.** For each invertible `t` there are energies that add and satisfy
energy times duration equals exponent. -/
theorem every_duration_allowed {R : Type*} [CommRing R] (k : R) (t : Rˣ) :
    ∃ w : ℤ →+ ℤ →+ R, ∀ m n, w m n * (t : R) = (m : R) * (n : R) * k := by
  refine ⟨AddMonoidHom.mk' (fun m => AddMonoidHom.mk' (fun n => (m : R) * (n : R) * (k * ↑t⁻¹))
    (fun a b => by push_cast; ring)) (fun a b => by ext; simp; ring), fun m n => ?_⟩
  simp only [AddMonoidHom.mk'_apply]
  linear_combination (m : R) * (n : R) * k * t.inv_mul

/-- **The whole turn of a pair does not add.** -/
theorem whole_turn_defect {R : Type*} [CommRing R] (k m m' n : R) :
    (m + m' + n) ^ 2 * k - (m + n) ^ 2 * k - (m' + n) ^ 2 * k = (2 * (m * m') - n ^ 2) * k := by
  ring

/-- **One thermal period.** -/
theorem thermal_period {R : Type*} [CommRing R] [IsDomain R] {w l c x : R} (hl : 2 * l ≠ 0)
    (h : w * (2 * l) = 2 * c * l * x) : w = c * x := by
  apply mul_right_cancel₀ hl
  linear_combination h

/-- **The cone is homogeneous.** -/
theorem cone_scale {R : Type*} [CommRing R] (q ω u s : R) :
    (s * ω) ^ 2 - (q - 1) ^ 2 * (s * u) ^ 2 = s ^ 2 * (ω ^ 2 - (q - 1) ^ 2 * u ^ 2) := by
  ring

end QOU.Electromagnetism.DurationOfMeeting
