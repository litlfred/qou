import QOU.Transcendental.Nuclear.CoulombBarrierReal.BarrierZero

/-!
Part of `QOU.Transcendental.Nuclear.CoulombBarrierReal`.

Archimedean step: T3 hasDerivAt_barrier
-/

open Real Set MeasureTheory intervalIntegral

namespace QOU.Transcendental.Nuclear.CoulombBarrierReal

theorem hasDerivAt_barrier {b r : ℝ} (hr : 0 < r) (hrb : r < b) :
    HasDerivAt (barrier b) (-√(b / r - 1)) r := by
  have hb : 0 < b := hr.trans hrb
  obtain ⟨s, hs⟩ : ∃ s, s = √(r / b) := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = √(1 - r / b) := ⟨_, rfl⟩
  have hq : 0 < r / b := div_pos hr hb
  have hq1 : 0 < 1 - r / b := sub_pos.mpr ((div_lt_one hb).mpr hrb)
  have hs0 : 0 < s := hs ▸ sqrt_pos.mpr hq
  have hc0 : 0 < c := hc ▸ sqrt_pos.mpr hq1
  have hs2 : s ^ 2 = r / b := by rw [hs, sq_sqrt hq.le]
  have hc2 : c ^ 2 = 1 - r / b := by rw [hc, sq_sqrt hq1.le]
  have hr' : r = b * s ^ 2 := by rw [hs2]; field_simp
  have hbr : b - r = b * c ^ 2 := by rw [hc2]; field_simp
  have hw : √(r * (b - r)) = b * s * c := by
    rw [hbr, show r * (b * c ^ 2) = (b * s * c) ^ 2 by rw [hr']; ring]
    exact sqrt_sq (by positivity)
  have hy : √(b / r - 1) = c / s := by
    rw [show b / r - 1 = (c / s) ^ 2 by
      rw [div_pow, div_sub_one hr.ne', hbr, hr']; field_simp]
    exact sqrt_sq (by positivity)
  have hs1 : s < 1 := by nlinarith
  have h1 : HasDerivAt (fun x => √(x / b)) (1 / b / (2 * √(r / b))) r :=
    ((hasDerivAt_id r).div_const b).sqrt hq.ne'
  have h2 := (hasDerivAt_arccos (x := √(r / b)) (by rw [← hs]; linarith)
    (by rw [← hs]; exact hs1.ne)).comp r h1
  have h3 : HasDerivAt (fun x => x * (b - x)) (1 * (b - r) + r * (0 - 1)) r :=
    (hasDerivAt_id r).mul ((hasDerivAt_const r b).sub (hasDerivAt_id r))
  have h4 := h3.sqrt (mul_pos hr (sub_pos.mpr hrb)).ne'
  have h5 := (h2.const_mul b).sub h4
  refine h5.congr_deriv ?_
  have hcs : √(1 - √(r / b) ^ 2) = c := by rw [sq_sqrt hq.le, hc]
  rw [hcs, hw, hy, ← hs, hbr, hr']
  have hsc : s ^ 2 = 1 - c ^ 2 := by rw [hs2, hc2]; ring
  field_simp
  rw [hsc]; ring

end QOU.Transcendental.Nuclear.CoulombBarrierReal
