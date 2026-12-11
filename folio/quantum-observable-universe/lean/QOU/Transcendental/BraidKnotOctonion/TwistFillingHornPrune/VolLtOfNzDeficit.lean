import QOU.Core.TwistFillingQr
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.TwistFillingQuadratic

/-!
# `vol_lt_of_nzDeficit`

One link of `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune`:
One horn for the twist family: Neumann–Zagier deficits order and prune twist knots.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 vol_lt_of_nzDeficit
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open Real QOU.Core.TwistFillingQuadratic

/-- **Named hypothesis** (effective Neumann–Zagier for the twist family). Not an axiom. -/
def NZDeficit (V : ℤ → ℝ) (Vinf C Q₀ : ℝ) : Prop :=
  ∀ n : ℤ, n ≠ 0 → Q₀ ≤ Qr n → |Vinf - V n - π ^ 2 / Qr n| ≤ C / Qr n ^ 2

/-- Strict volume order from the deficit order. -/
theorem vol_lt_of_nzDeficit {V : ℤ → ℝ} {Vinf C Q₀ : ℝ} (h : NZDeficit V Vinf C Q₀)
    {n m : ℤ} (hn : n ≠ 0) (hm : m ≠ 0) (hQn : Q₀ ≤ Qr n) (hQm : Q₀ ≤ Qr m)
    (hgap : C * (1 / Qr n ^ 2 + 1 / Qr m ^ 2) < π ^ 2 * (1 / Qr n - 1 / Qr m)) :
    V n < V m := by
  have h1 := abs_le.mp (h n hn hQn)
  have h2 := abs_le.mp (h m hm hQm)
  have e1 : π ^ 2 / Qr n = π ^ 2 * (1 / Qr n) := by ring
  have e2 : π ^ 2 / Qr m = π ^ 2 * (1 / Qr m) := by ring
  have e3 : C / Qr n ^ 2 = C * (1 / Qr n ^ 2) := by ring
  have e4 : C / Qr m ^ 2 = C * (1 / Qr m ^ 2) := by ring
  rw [e1, e3] at h1
  rw [e2, e4] at h2
  nlinarith [h1.1, h1.2, h2.1, h2.2]

end QOU.Transcendental.TwistFillingHornPrune
