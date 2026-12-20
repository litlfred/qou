/-
Photon wiring share quantisation (bean qou-rnv9, PR 14142, addendum C).

Hypothesis W says a bond's share is (number of photon wirings it carries)/4,
so every share lies in {0, 1/4, 1/2, 3/4, 1}. The proved occupancy of a
degree-`d` site is `min(1, 3/d)`. This file shows, over ℕ and with no
measured input, that the two agree only on degrees `d ≤ 3` or `d ∣ 12`.

For `d > 3` the occupancy is `3/d`, and `3/d = k/4` means `12 = k * d`.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum

namespace QOU.Nuclear.PhotonWiringShareQuantisation

/-- For a degree above 3, a wiring share `k/4` equal to the occupancy `3/d`
(cleared of denominators: `3 * 4 = k * d`) forces `d ∣ 12`. -/
theorem dvd_twelve_of_wiring_share {d k : ℕ} (h : 3 * 4 = k * d) : d ∣ 12 :=
  ⟨k, by rw [Nat.mul_comm d k]; omega⟩

/-- Conversely, every divisor of 12 gives a wiring count `k = 12 / d`. -/
theorem wiring_share_of_dvd_twelve {d : ℕ} (h : d ∣ 12) : 3 * 4 = (12 / d) * d := by
  rw [Nat.div_mul_cancel h]

/-- The degrees above 3 on which hypothesis W can match the occupancy:
exactly 4, 6 and 12. Degrees 5, 7, 8, 9, 10, 11 and every degree above 12
are excluded. -/
theorem wiring_compatible_degrees {d : ℕ} (hd : 3 < d) :
    (∃ k : ℕ, 3 * 4 = k * d) ↔ d = 4 ∨ d = 6 ∨ d = 12 := by
  constructor
  · rintro ⟨k, hk⟩
    have hdvd : d ∣ 12 := dvd_twelve_of_wiring_share hk
    have hle : d ≤ 12 := Nat.le_of_dvd (by norm_num) hdvd
    interval_cases d <;> simp_all <;> omega
  · rintro (rfl | rfl | rfl)
    · exact ⟨3, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨1, rfl⟩

end QOU.Nuclear.PhotonWiringShareQuantisation
