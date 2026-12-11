import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# `summable_of_abs_le_geometric`

One link of `QOU.Transcendental.Core.GeometricSeriesLocatedCut`:
Geometrically dominated series as located cuts, with an explicit rate.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 summable_of_abs_le_geometric
-/

set_option autoImplicit false

namespace QOU.Transcendental.GeometricSeriesLocatedCut

open QOU.Core.CutLimit

variable {f : ℕ → ℝ} {C r : ℝ}

/-- A series dominated by `C·r^m`, `0 ≤ r < 1`, is summable. -/
theorem summable_of_abs_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) : Summable f :=
  Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun m => by rw [Real.norm_eq_abs]; exact h m)
    ((summable_geometric_of_lt_one hr0 hr).mul_left C))

end QOU.Transcendental.GeometricSeriesLocatedCut
