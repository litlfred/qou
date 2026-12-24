import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import QOU.Core.DilogPartBSchedule
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# Dilog Part-B W-P1 — the a.e. Borel–Cantelli assembly, analytic + schedule bricks

The two hard endpoints of the a.e. positive are proved on `main`: the deterministic
`branch_gap_lower_of_fract` (no-resonance ⇒ gap, `DilogPartBBorelCantelli`) and the
`volume_window_le_geom` measure bound (`DilogPartBWindowMeasure`).  This file provides the
**analytic + schedule inputs** to the Borel–Cantelli assembly, for the canonical Faddeev
schedule

`q_m := 1 + 1/(m+1) → 1⁺`,   `ε_m := 1/(m+1)² = (q_m − 1)²`   (summable).

The key analytic fact is that the **boundary-term majorant vanishes**:

`(q_m − 1)·(−log((ε_m/4)(q_m−1))) → 0`.

Because `ε_m = (q_m−1)²`, the majorant argument is `(q_m−1)³/4`, so with `w := q_m−1 → 0⁺`,
`(q_m−1)·(−log(w³/4)) = w·log 4 − 3·(w·log w) → 0` — reusing the `t·log t → 0` seed
`tendsto_mul_log_nhdsWithin_zero` (#4270).  With `branch_gap_lower_of_fract` (which gives
`δ_m ≥ (ε_m/4)(q_m−1)`) this majorant squeezes the boundary term `(q_m−1)·(−log δ_m) → 0` on
the a.e. no-resonance set; the remaining measure-side plumbing (`ENNReal` summability of
`Σ volume(W_m)`, `measure_limsup_eq_zero`, `ae` threading) is bean `qou-a0li`.

## Base ring (§7c)

Archimedean throughout (`ℝ`): `Real.log`, `atTop` limits.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; docs/coordination/dilog-part-b-cusp-attack.md; bean qou-a0li, qou-zuuz

Archimedean step: T2 `tendsto_boundary_majorant` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.

The schedule `qSeqBC`, the widths `epsBC` and their algebraic identities are in `QOU.Core.DilogPartBSchedule`. The remaining 5 statement(s) of this file are one per module in the `DilogPartBAEAssembly/` chain; import `QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoBoundaryMajorant` for all of them.

-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed


open Filter Topology


/-! The schedule `qSeqBC`, the widths `epsBC` and their identities are in
`QOU.Core.DilogPartBSchedule`. -/

end QOU.Archimedean
