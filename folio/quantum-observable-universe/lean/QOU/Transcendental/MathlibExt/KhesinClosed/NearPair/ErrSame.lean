import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairDiff

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `err_same`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 err_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- The error of the linear approximation for times with the same sign. -/
lemma err_same {d κ δ K t a : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (hK : 0 ≤ K) (ht : 0 ≤ t) (ha : 0 ≤ a)
    (h1 : t ≤ δ) (h2 : t ≤ 1) (h3 : a ≤ δ) :
    2 * K * t ^ 2 * (d + κ) + K * a ^ 2 + a * (K * t) ≤ δ * (3 * K) * (d + (a + t * κ)) := by
  have hδ := ht.trans h1
  have b1 : t ^ 2 * (d + κ) ≤ δ * (d + t * κ) := by
    calc t ^ 2 * (d + κ) = t * (t * d + t * κ) := by ring
      _ ≤ δ * (1 * d + t * κ) := by gcongr
      _ = _ := by ring
  have b2 : a ^ 2 ≤ δ * a := by rw [pow_two]; gcongr
  have b3 : a * t ≤ δ * a := by rw [mul_comm]; gcongr
  have b4 : 0 ≤ δ * (d + t * κ) := by positivity
  calc _ = K * (2 * (t ^ 2 * (d + κ)) + a ^ 2 + a * t) := by ring
    _ ≤ K * (2 * (δ * (d + t * κ)) + δ * a + δ * a) := by gcongr
    _ ≤ K * (3 * (δ * (d + t * κ)) + 3 * (δ * a)) := by
        have : 0 ≤ δ * a := by positivity
        exact mul_le_mul_of_nonneg_left (by linarith) hK
    _ = _ := by ring

end MathlibExt.KhesinClosed
