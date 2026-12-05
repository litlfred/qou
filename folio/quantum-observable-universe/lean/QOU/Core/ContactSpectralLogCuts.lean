import QOU.Core.LogCutOrder
import QOU.MassTheory.MTower.ContactSpectralFunctional

/-!
# QOU.Core.ContactSpectralLogCuts — Construction B's log readings, on cuts

Strangler shard S2 (2026-12-05). `Transcendental/MassTheory/MTower/ContactSpectralFunctionalReal`
reads the polynomial inequalities of `QOU.MassTheory.MTower.ContactSpectralFunctional` through
`Real.log`. Here the same readings are stated on cuts at rational couplings: the log cut of
the smaller polynomial lies strictly below the log cut of the larger one (`CutBelow`, an
upper probe below a lower probe). Each is the polynomial inequality composed with
`logCut_below`, the strict monotonicity of `log` on cuts.

* `triangle_sub_pairwise_cut`: `log (1+3z)² < log (1+2z)³`, i.e. `B(K₃) < 3 B(K₂)` at one level.
* `tetra_sub_pairwise_cut`: `log (1+4z)³ < log (1+2z)⁶`, i.e. `B(K₄) < 6 B(K₂)`.
* `four_body_pos_cut`: `log (1+3z)⁸ < log ((1+4z)³ (1+2z)⁶)`, the four-body cumulant is positive.
* `slot_*_cut`: the same at every slot level `z = slotZ q s c m` with rational `q > 1`,
  `s ≥ 0`, `c > 0`.

The log cut of a power is read as the multiple of the log (`log xᵏ = k log x`) only at the
real place, so the statements keep the powers inside the log. The real readings
(`Real.log`, real `z`, the `tsum` over levels) stay in the Transcendental module.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ContactSpectralLogCuts

open QOU.Core.OddModulus QOU.Core.CutApplyOrder QOU.Core.LogCutOrder QOU.MassTheory.MTower.ContactSpectralFunctional

/-- **Triangle versus pairwise, on cuts.** `log (1+3z)² < log (1+2z)³` for rational `z > 0`. -/
theorem triangle_sub_pairwise_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 3 * z) ^ 2)) (logCut ((1 + 2 * z) ^ 3)) :=
  logCut_below (by positivity) (triangle_poly_sub_pairwise hz)

/-- **Tetrahedron versus pairwise, on cuts.** `log (1+4z)³ < log (1+2z)⁶` for rational `z > 0`. -/
theorem tetra_sub_pairwise_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 4 * z) ^ 3)) (logCut ((1 + 2 * z) ^ 6)) := by
  have h : (1 + 4 * z) ^ 3 < (1 + 2 * z) ^ 6 := by
    rw [show (1 + 2 * z) ^ 6 = ((1 + 2 * z) ^ 2) ^ 3 by ring]
    exact pow_lt_pow_left₀ (tetra_poly_sub_pairwise hz) (by positivity) (by norm_num)
  exact logCut_below (by positivity) h

/-- **The four-body cumulant is positive, on cuts.**
`log (1+3z)⁸ < log ((1+4z)³ (1+2z)⁶)` for rational `z > 0`. -/
theorem four_body_pos_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 3 * z) ^ 8)) (logCut ((1 + 4 * z) ^ 3 * (1 + 2 * z) ^ 6)) :=
  logCut_below (by positivity) (four_body_poly_pos hz)

/-- The slot level is a positive rational coupling. -/
theorem slotZ_pos_rat {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    0 < slotZ q s c m := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have he := slotEps_pos hq hu m
  exact slotZ_pos hq hu hs hc m (isUnit_iff_ne_zero.mpr (by positivity))

/-- **B3 at slot level `m`, on cuts** (rational `q > 1`, `s ≥ 0`, `c > 0`). -/
theorem slot_triangle_sub_pairwise_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c)
    (m : ℕ) :
    CutBelow (logCut ((1 + 3 * slotZ q s c m) ^ 2)) (logCut ((1 + 2 * slotZ q s c m) ^ 3)) :=
  triangle_sub_pairwise_cut (slotZ_pos_rat hq hs hc m)

/-- **B4 at slot level `m`, on cuts.** -/
theorem slot_tetra_sub_pairwise_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c)
    (m : ℕ) :
    CutBelow (logCut ((1 + 4 * slotZ q s c m) ^ 3)) (logCut ((1 + 2 * slotZ q s c m) ^ 6)) :=
  tetra_sub_pairwise_cut (slotZ_pos_rat hq hs hc m)

/-- **Four-body positivity at slot level `m`, on cuts.** -/
theorem slot_four_body_pos_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    CutBelow (logCut ((1 + 3 * slotZ q s c m) ^ 8))
      (logCut ((1 + 4 * slotZ q s c m) ^ 3 * (1 + 2 * slotZ q s c m) ^ 6)) :=
  four_body_pos_cut (slotZ_pos_rat hq hs hc m)

end QOU.Core.ContactSpectralLogCuts
