import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairLowSame

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `num_same`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 num_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- The numerator, in terms of the values at the closest points. -/
lemma num_same {d κ K t a P Y Y' m : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 1 ≤ K) (ht : 0 ≤ t)
    (ha : 0 ≤ a) (t1 : t ≤ 1) (hm : m = d + κ * t)
    (hP : P ≤ 2 * (d * κ) + 8 * (2 * K) ^ 2 * (t * (d + κ) * (d + κ * t)))
    (hY : Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ)) (hY' : Y' ≤ κ + 2 * K * t * (d + κ)) :
    12 * K ^ 3 * (P + a * Y + a ^ 2 * Y' + a ^ 3) ≤ 384 * K ^ 5 *
      (d * κ + t * (d + κ) * m + a * m + a ^ 2 * (d + κ) + a ^ 3) := by
  have hK0 : 0 ≤ K := by linarith
  have hm0 : 0 ≤ m := by rw [hm]; positivity
  have hdκ : t * (d + κ) ≤ m := by rw [hm]; nlinarith
  have k1 : 1 + 2 * K ≤ 32 * K ^ 2 := by nlinarith
  have k2 : (1 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have k3 : (2 : ℝ) ≤ 32 * K ^ 2 := by nlinarith
  have y1 : Y ≤ 32 * K ^ 2 * m := by
    calc Y ≤ d + t * κ + 2 * K * t ^ 2 * (d + κ) := hY
      _ = m + 2 * K * t * (t * (d + κ)) := by rw [hm]; ring
      _ ≤ m + 2 * K * 1 * m := by gcongr
      _ = (1 + 2 * K) * m := by ring
      _ ≤ _ := by gcongr
  have y2 : Y' ≤ 32 * K ^ 2 * (d + κ) := by
    calc Y' ≤ κ + 2 * K * t * (d + κ) := hY'
      _ ≤ (d + κ) + 2 * K * 1 * (d + κ) := by gcongr; linarith
      _ = (1 + 2 * K) * (d + κ) := by ring
      _ ≤ _ := by gcongr
  have y3 : P ≤ 32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m) := by
    refine hP.trans (add_le_add (by gcongr) (le_of_eq (by rw [hm]; ring)))
  calc _ ≤ 12 * K ^ 3 * ((32 * K ^ 2 * (d * κ) + 32 * K ^ 2 * (t * (d + κ) * m)) +
        a * (32 * K ^ 2 * m) + a ^ 2 * (32 * K ^ 2 * (d + κ)) + 32 * K ^ 2 * a ^ 3) := by
        gcongr
        exact le_mul_of_one_le_left (by positivity) k2
    _ = _ := by ring

end MathlibExt.KhesinClosed
