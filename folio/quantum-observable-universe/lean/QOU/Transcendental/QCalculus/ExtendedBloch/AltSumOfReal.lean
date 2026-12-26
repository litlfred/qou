import QOU.Transcendental.QCalculus.ExtendedBloch.DefectOfReal

/-!
# The five-term relation over the upper half plane, and its lifts: `altSum_ofReal`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

section Real

variable {x y : ℝ} (h0 : 0 < y) (hyx : y < x) (h1 : x < 1)
include h0 hyx h1

open QOU.QBeta.FiveTwoComplexPentagon FiveTwoRogersReflection in
/-- Abel's five-term relation at a real configuration. -/
theorem altSum_ofReal : altSum (zeroLift (x : ℂ) y) = 0 := by
  have hx : 0 < x := h0.trans hyx
  have hy1 : y < 1 := hyx.trans h1
  have h1y : (1 : ℝ) - y ≠ 0 := by linarith
  obtain ⟨t, ht, t0, t1, t2, t3, t4⟩ := five_ofReal h0 hyx h1
  have hv : ∀ i, rog (zeroLift (x : ℂ) y i)
      = cls (((rogersL (t i) - Real.pi ^ 2 / 6 : ℝ)) : ℂ) := fun i => by
    change rog (zeroPt (five (x : ℂ) y i)) = _
    rw [(ht i).1, rog_zeroPt (ofReal_mem_rogersDomain (ht i).2.1 (ht i).2.2),
      cRogersL_ofReal (ht i).2.1 (ht i).2.2]
    push_cast; rfl
  have hp := rogersL_pentagon hx h1 (div_pos h0 hx) ((div_lt_one hx).mpr hyx)
  rw [mul_div_cancel₀ _ hx.ne'] at hp
  have r1 := rogersL_one_sub h0 hy1
  have r3 := rogersL_one_sub (ht 3).2.1 (ht 3).2.2
  rw [t3, show 1 - y * (1 - x) / (x * (1 - y)) = (1 - y / x) / (1 - y) by
    field_simp; ring] at r3
  have hs : (rogersL (t 0) - Real.pi ^ 2 / 6) - (rogersL (t 1) - Real.pi ^ 2 / 6)
      + (rogersL (t 2) - Real.pi ^ 2 / 6) - (rogersL (t 3) - Real.pi ^ 2 / 6)
      + (rogersL (t 4) - Real.pi ^ 2 / 6) = 0 := by
    rw [t0, t1, t2, t3, t4]
    linarith
  unfold altSum
  rw [hv, hv, hv, hv, hv, ← map_sub, ← map_add, ← map_sub, ← map_add, ← ofReal_sub,
    ← ofReal_add, ← ofReal_sub, ← ofReal_add, hs, ofReal_zero, map_zero]

end Real

end ExtendedBloch
