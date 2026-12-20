import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.LawInverts
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 2 of 9: `golden_quantum_dimension`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 golden_quantum_dimension
-/

namespace OneLoopPrefactorInvariance
open Real

/-! ### The `Σ(2,3,5)` keystone dimension tower is exact `φ`-algebra

Separate arc, same file because it is the same question asked on the other side
of the hyperbolic/Seifert divide. At `r = 5` the quantum dimensions are
`[1] = [4] = 1`, `[2] = [3] = φ`, `[5] = 0`, `[6] = −1`, and the corpus's
`Σ(2,3,5)` keystone (`lr_modulus_identification_sigma235.py`) builds a tower of
global dimensions on them. The ratios in that tower are exact identities in
`ℚ(√5)` forced by the affine `Ê₈` McKay marks (`2 cos(π/5) = φ`), proved below.

`golden_quantum_dimension` grounds it: `[2] = 2cos(π/5) = φ`, from Mathlib's
`Real.cos_pi_div_five`, so the tower's input is a theorem rather than a table.

The payoff is that the cinquefoil — the `brings-surface` chapter's `ζ₅` carrier —
has `|V(T_{2,5})(ζ₁₀)|² = 1 + φ² = D²_Fib`, and hence sits exactly at the bottom
of that tower.

WHAT THIS DOES NOT SAY. This is *not* the `c_σ` law. `c_σ` is the asymptotic
constant of the colored Jones of a **cusped** complement with `Vol > 0`, power
`N^{3/2}`, growth `e^{Vol·N/2π}`; the keystone's `S_ℓ` is a flat-connection
amplitude in the WRT invariant of a **closed** manifold with `Vol = 0`, power
`√N`, exponential a pure phase. Both carry a forced constant, by different
mechanisms — `k = 2^{−1/2}` by the Gaussian saddle above, the keystone's `√2` by
the 2:1 fold `D²_{Ê₈} = 2 D²_MTC` proved below. They share `ℚ(√5)` by cyclotomy,
not by mechanism.

-- Ref: [hikami2005brieskorn] https://doi.org/10.1142/S0129167X05003004 (arXiv:math-ph/0405028, eqs. 2.11–2.12, 3.1, 3.8, §6)
-- Ref: [leitner2026] computations/lr_modulus_identification_sigma235.py
-- Ref: [leitner2026] computations/probes/bring_golden_jones_probe.py
-/

/-- Quantum dimensions at `r = 5`, on the affine `Ê₈` McKay marks. -/
noncomputable def qdim5 (φ : ℝ) : ℕ → ℝ
  | 1 => 1
  | 2 => φ
  | 3 => φ
  | 4 => 1
  | 5 => 0
  | 6 => -1
  | _ => 0

/-- **`[2] = 2cos(π/5) = φ`.**  The tower's input is a theorem, not a table. -/
theorem golden_quantum_dimension :
    2 * Real.cos (π / 5) = (1 + Real.sqrt 5) / 2 := by
  rw [Real.cos_pi_div_five]; ring
end OneLoopPrefactorInvariance
