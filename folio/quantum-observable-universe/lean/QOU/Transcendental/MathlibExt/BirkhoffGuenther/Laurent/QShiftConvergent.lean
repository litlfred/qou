import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent.NormUnitsZpowLe

/-!
# The ring of convergent Laurent series and its `q`-shift: `qShift_convergent`

A step of `Laurent`.

Archimedean step: T2 qShift_convergent
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

theorem qShift_convergent (q : Rˣ) {f : HahnSeries ℤ R} (hf : Convergent f.coeff) :
    Convergent (qShift q f).coeff := by
  obtain ⟨⟨N, hN⟩, C, r, hr, h⟩ := hf
  set c := 1 + ‖(q : R)‖ + ‖(↑q⁻¹ : R)‖ with hc
  have hc1 : 1 ≤ c := by rw [hc]; linarith [norm_nonneg (q : R), norm_nonneg (↑q⁻¹ : R)]
  have hc0 : 0 < c := by linarith
  refine convergent_coeff (C := |C| * c ^ (2 * N.natAbs)) (r := c * r) (by positivity) fun n => ?_
  rcases lt_or_ge n N with hn | hn
  · rw [qShift_coeff, hN n hn, mul_zero, norm_zero]; positivity
  have h1 : c ^ n.natAbs ≤ c ^ (2 * N.natAbs) * c ^ n := by
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_add₀ hc0.ne']
    exact zpow_le_zpow_right₀ hc1 (by omega)
  calc _ ≤ c ^ n.natAbs * ‖f.coeff n‖ := norm_units_zpow_le q n _
    _ ≤ (c ^ (2 * N.natAbs) * c ^ n) * (|C| * r ^ n) := by
        gcongr; exact (h n).trans (by gcongr; exact le_abs_self C)
    _ = _ := by rw [mul_zpow]; ring

end MathlibExt.BirkhoffGuenther
