import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals.MajorNonneg

/-!
# Three planar integrals: `div_le_major`

One step towards `lintegral_major_le`; see `PlanarIntegrals.lean`.

Archimedean step: T3 div_le_major
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- The bound for the numerator, divided by the cube of the distance. -/
theorem div_le_major {d κ t x A B N W r a : ℝ} (hd : 0 < d) (hκ : 0 ≤ κ) (ht : t = |r|)
    (hx : x = |a|) (ht1 : t ≤ 1) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hN : N ≤ A * (d * κ + t * (d + κ) * (d + κ * t) + x * (d + κ * t) + x ^ 2 * (d + κ) + x ^ 3))
    (hW : d + κ * t + x ≤ B * W) : N / W ^ 3 ≤ 3 * A * B ^ 3 * major d κ r a := by
  have t0 : 0 ≤ t := ht ▸ abs_nonneg r
  have x0 : 0 ≤ x := hx ▸ abs_nonneg a
  have hkt : 0 ≤ κ * t := mul_nonneg hκ t0
  set m := d + κ * t with hm
  have m0 : 0 < m := by positivity
  set D := m + x with hD
  have D0 : 0 < D := by positivity
  have hBW : 0 < B * W := D0.trans_le hW
  have W0 : 0 < W := (pos_iff_pos_of_mul_pos hBW).1 (by
    rcases hB.eq_or_lt with h | h
    · rw [← h, zero_mul] at hBW; exact absurd hBW (lt_irrefl _)
    · exact h)
  have hmaj : major d κ r a = 1 + κ / (κ * t + x) + m / D ^ 2 + d * κ / D ^ 3 := by
    rw [major, ← ht, ← hx]
  have c0 : 0 ≤ κ / (κ * t + x) := by positivity
  have c1 : t * (d + κ) * m / D ^ 3 ≤ m / D ^ 2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : t * (d + κ) ≤ D := by nlinarith
    calc t * (d + κ) * m * D ^ 2 ≤ D * m * D ^ 2 := by gcongr
      _ = _ := by ring
  have c2 : x * m / D ^ 3 ≤ m / D ^ 2 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    calc x * m * D ^ 2 ≤ D * m * D ^ 2 := by gcongr; linarith
      _ = _ := by ring
  have c3 : x ^ 2 * d / D ^ 3 ≤ 1 := by
    rw [div_le_one (by positivity)]
    calc x ^ 2 * d ≤ D ^ 2 * D := by gcongr <;> linarith
      _ = _ := by ring
  have c4 : x ^ 2 * κ / D ^ 3 ≤ κ / (κ * t + x) := by
    rcases x0.eq_or_lt with h | h
    · have : x ^ 2 * κ / D ^ 3 = 0 := by rw [← h]; simp
      rw [this]; exact c0
    · rw [div_le_div_iff₀ (by positivity) (by positivity)]
      calc x ^ 2 * κ * (κ * t + x) ≤ D ^ 2 * κ * D := by gcongr <;> linarith
        _ = _ := by ring
  have c5 : x ^ 3 / D ^ 3 ≤ 1 := by
    rw [div_le_one (by positivity)]
    gcongr; linarith
  have c6 : (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3 ≤
      3 * major d κ r a := by
    have : (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3 =
        d * κ / D ^ 3 + t * (d + κ) * m / D ^ 3 + x * m / D ^ 3 + x ^ 2 * d / D ^ 3 +
          x ^ 2 * κ / D ^ 3 + x ^ 3 / D ^ 3 := by ring
    rw [this, hmaj]
    have : 0 ≤ d * κ / D ^ 3 := by positivity
    have : 0 ≤ m / D ^ 2 := by positivity
    linarith
  have hP : 0 ≤ d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3 := by positivity
  calc N / W ^ 3 ≤ A * (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / W ^ 3 := by
        gcongr
    _ ≤ A * (d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) * (B ^ 3 / D ^ 3) := by
        rw [div_eq_mul_inv]
        gcongr
        rw [inv_eq_one_div, div_le_div_iff₀ (by positivity) (by positivity), one_mul, ← mul_pow]
        gcongr
    _ = A * B ^ 3 * ((d * κ + t * (d + κ) * m + x * m + x ^ 2 * (d + κ) + x ^ 3) / D ^ 3) := by
        ring
    _ ≤ A * B ^ 3 * (3 * major d κ r a) := by gcongr
    _ = _ := by ring

end MathlibExt.KhesinClosed
