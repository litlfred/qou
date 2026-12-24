import QOU.Transcendental.QCalculus.PhiBProd.FaddeevPhiPhiBProd

/-!
# `PhiBProd`, step 13 of 22: `substrateB_re_pos`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T3 substrateB_re_pos
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-! ## The substrate b-map lands in the product-supported branch

The physical b-map pinned by the numerical battery (PR #3540,
`computations/qbeta/phi-b-substrate-regime.witness.json`) is
`b(t) = √(t/2π)·e^{iπ/4}` with `t = ln q₀ > 0`.  Here we prove the two facts
that place it in scope: `Re b > 0` (the `FaddeevPhi.hb` precondition) and
`Im b² > 0` (the branch on which the modular-double product converges — the
regime of `faddeevPhi_phiBProd`).  With the pending `Multipliable` discharge,
`faddeevPhi_phiBProd (substrateB t) …` becomes the physical instance. -/

/-- The substrate b-map `b(t) = √(t/2π)·e^{iπ/4}` (`t = ln q₀`). -/
noncomputable def substrateB (t : ℝ) : ℂ :=
  (Real.sqrt (t / (2 * Real.pi)) : ℂ) * Complex.exp ((Real.pi / 4 : ℝ) * I)

/-- `Re (substrateB t) > 0` for `t > 0` — the `FaddeevPhi.hb` precondition
holds at the physical map. -/
theorem substrateB_re_pos {t : ℝ} (ht : 0 < t) : 0 < (substrateB t).re := by
  unfold substrateB
  rw [Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re, Real.cos_pi_div_four]
  have hr : 0 < Real.sqrt (t / (2 * Real.pi)) :=
    Real.sqrt_pos.mpr (div_pos ht (by positivity))
  positivity

end QOU.MathlibExt.PhiBProd
