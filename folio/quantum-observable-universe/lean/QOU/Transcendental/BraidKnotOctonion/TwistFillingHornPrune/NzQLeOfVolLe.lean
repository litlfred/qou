import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.DeficitPosOfNzDeficit

/-!
# `nzQ_le_of_vol_le`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune`:
One horn for the twist family: Neumann–Zagier deficits order and prune twist knots.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 nzQ_le_of_vol_le
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open Real QOU.Core.TwistFillingQuadratic

/-- **Census pruning.** A twist knot of volume at most `V* < V∞` has
`Q(1, n) ≤ (π² + C/Q₀)/(V∞ − V*)`. -/
theorem nzQ_le_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ} (h : NZDeficit V Vinf C Q₀)
    (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n)
    (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    Qr n ≤ (π ^ 2 + C / Q₀) / (Vinf - Vstar) := by
  have hq := Qr_pos n hn
  have h2 := (abs_le.mp (h n hn hQ)).2
  have hCQ : C / Qr n ^ 2 ≤ (C / Q₀) / Qr n := by
    rw [div_div, pow_two]
    apply div_le_div_of_nonneg_left hC (by positivity)
    exact mul_le_mul_of_nonneg_right hQ hq.le
  have hdef : Vinf - Vstar ≤ (π ^ 2 + C / Q₀) / Qr n := by
    rw [add_div]; linarith
  have hpos : 0 < Vinf - Vstar := by linarith
  rw [le_div_iff₀ hpos]
  rw [le_div_iff₀ hq] at hdef
  linarith

end QOU.Transcendental.TwistFillingHornPrune
