import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.VolLtOfNzDeficit

/-!
# `deficit_pos_of_nzDeficit`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune`:
One horn for the twist family: Neumann–Zagier deficits order and prune twist knots.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 deficit_pos_of_nzDeficit
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open Real QOU.Core.TwistFillingQuadratic

/-- The deficit is positive once `Q > C/π²`. -/
theorem deficit_pos_of_nzDeficit {V : ℤ → ℝ} {Vinf C Q₀ : ℝ} (h : NZDeficit V Vinf C Q₀)
    {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n) (hC : C < π ^ 2 * Qr n) : V n < Vinf := by
  have hq := Qr_pos n hn
  have h1 := (abs_le.mp (h n hn hQ)).1
  have key : C / Qr n ^ 2 < π ^ 2 / Qr n := by
    rw [div_lt_div_iff₀ (by positivity) hq]
    nlinarith
  linarith

end QOU.Transcendental.TwistFillingHornPrune
