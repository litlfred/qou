import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.StripTanPos

/-!
# The rhombic strip of the colour ladder never straightens — evaluation layer (`ℝ`)

Archimedean half (§7c) of `KenyonChainKron.lean`, bean `qou-mx0b`. F3c's closure probe
(`computations/probes/mtower/f3c_closure_probe.out.txt`, C1) tested the two-rail rhombic strip of
the colour ladder at `q₀` only: the products `tan α_{k−1} tan α_k` came out `> 1` for `k = 2..5`,
and the boundary turning `τ_k = 2(α_{k−1} + α_k) − π` approached `2 gd(ln q)`. Here these become
theorems for every `q > 1`.

The step angle is `α_k = arctan √([k+2]/[k])` for `k ≥ 1`; it satisfies the corpus definition
`cos² α_k = [k]/([2][k+1])` (`cos_sq_stepAngle`).

* `stepAngle_add_gt`: `α_k + α_{k+1} > π/2`, so the turning `τ_{k+1} > 0` at every rung vertex
  (`turning_pos`); a straight strip (`τ = 0`) never occurs. The gap is exact:
  `tan² α_k tan² α_{k+1} − 1 = [2][2k+3]/([k][k+1])` (`flat_strip_gap`).
* `stepAngle_strictAnti`: `α_{k+1} < α_k` (from `[k+1][k+2] − [k][k+3] = [2]`), so `τ` strictly
  decreases.
* `turning_tendsto`: `τ_k → 4 arctan q − π = 2 gd(ln q)` (from `[k+2] − q²[k] = [2] q⁻ᵏ`), and
  `4 arctan q − π > 0` (`turning_limit_pos`). The turning never reaches `0`.

No `sorry`, no axiom.

The earlier steps of this file are a chain of modules under `KenyonChainKronReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 cos_sq_stripAngle
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
theorem cos_sq_stripAngle (hq : 1 < q) :
    Real.cos (Real.arctan (stripTan q)) ^ 2 = 2 / (q + q⁻¹) ∧
      Real.cos (Real.arctan (stripTan q)) ^ 2 = 1 / Real.cosh (Real.log q) := by
  have hq0 : 0 < q := by linarith
  have hsum : 0 < q + q⁻¹ := by positivity
  have h1 : Real.cos (Real.arctan (stripTan q)) ^ 2 = 2 / (q + q⁻¹) := by
    rw [Real.cos_sq_arctan]
    have := stripTan_mass hq
    rw [show stripTan q ^ 2 = (q + q⁻¹ - 2) / 2 by linarith]
    have hden : (1 + (q + q⁻¹ - 2) / 2) = (q + q⁻¹) / 2 := by ring
    rw [hden, one_div_div]
  refine ⟨h1, ?_⟩
  rw [h1, Real.cosh_log hq0]
  field_simp

end QOU.MassTheory.MTower.KenyonChainKron
