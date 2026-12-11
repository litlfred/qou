import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge

/-!
# `linear_relation_iff_tendsto`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 linear_relation_iff_tendsto
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

/-- **A relation fixes the rate, exactly.** For any sequence `s → v`, a linear relation
`a + bπ + c·v = 0` (`c ≠ 0`) holds iff `s → −a/c − (b/c)·π`. -/
theorem linear_relation_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v))
    {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * v = 0 ↔
      Tendsto s atTop (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  have key : (a : ℝ) + (b : ℝ) * π + (c : ℝ) * v = 0 ↔ v = -(a : ℝ) / c - ((b : ℝ) / c) * π := by
    constructor
    · intro h; field_simp; linear_combination h
    · intro h; rw [h]; field_simp; ring
  rw [key]
  constructor
  · intro h; rwa [← h]
  · intro h; exact tendsto_nhds_unique hs h

end QOU.Archimedean.KnotRateRelations
