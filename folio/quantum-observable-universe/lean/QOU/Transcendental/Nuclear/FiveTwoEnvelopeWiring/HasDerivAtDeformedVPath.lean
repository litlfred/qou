import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.HasDerivAtLogNegOfReal
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 4 of 10: `hasDerivAt_deformedV_path`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_deformedV_path
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **The total derivative along any differentiable path.**

Four applications of the one-variable chain rule, collected by `dV_collect`. -/
theorem hasDerivAt_deformedV_path {X Y : ℝ → ℂ} {X' Y' : ℂ} {s : ℝ}
    (hX : HasDerivAt X X' s) (hY : HasDerivAt Y Y' s)
    (hx0 : X s ≠ 0) (hy0 : Y s ≠ 0)
    (hc₁ : Y s ∈ notCut) (hc₂ : X s * Y s ∈ notCut) (hc₃ : Y s / X s ∈ notCut)
    (hn₂ : X s * Y s ≠ 0) (hn₃ : Y s / X s ≠ 0)
    (hlogd : HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s) :
    HasDerivAt (fun u => deformedV (X u, Y u))
      (dVdx (X s) (Y s) * X' + dVdy (X s) (Y s) * Y') s := by
  -- the four inner paths
  have hprod : HasDerivAt (fun u => X u * Y u) (X' * Y s + X s * Y') s := hX.mul hY
  have hquot : HasDerivAt (fun u => Y u / X u) ((Y' * X s - Y s * X') / X s ^ 2) s :=
    hY.div hX hx0
  -- the four outer derivatives
  have h1 : HasDerivAt (fun u => cLiTwoExt (Y u))
      (-(Complex.log (1 - Y s) / Y s) * Y') s :=
    (hasDerivAt_cLiTwoExt' hc₁ hy0).comp s hY
  have h2raw := (hasDerivAt_cLiTwoExt' hc₂ hn₂).comp s hprod
  have h2 : HasDerivAt (fun u => cLiTwoExt (X u * Y u))
      (-(Complex.log (1 - X s * Y s) / (X s * Y s)) * (X' * Y s + X s * Y')) s := h2raw
  have h3raw := (hasDerivAt_cLiTwoExt' hc₃ hn₃).comp s hquot
  have h3 : HasDerivAt (fun u => cLiTwoExt (Y u / X u))
      (-(Complex.log (1 - Y s / X s) / (Y s / X s)) * ((Y' * X s - Y s * X') / X s ^ 2)) s := h3raw
  have hlog := hlogd
  have h4 : HasDerivAt (fun u => Complex.log (-Y u) ^ 2)
      (2 * Complex.log (-Y s) * (Y' / Y s)) s := by
    have := hlog.fun_pow 2
    simpa [pow_one, mul_comm, mul_assoc, mul_left_comm] using this
  -- add and collect
  have hsum := ((h1.add h2).add h3).add h4
  unfold deformedV dVdx dVdy
  convert hsum using 1
  exact (dV_collect (L₁ := Complex.log (1 - Y s)) (L₂ := Complex.log (1 - X s * Y s))
    (L₃ := Complex.log (1 - Y s / X s)) (M := Complex.log (-Y s)) hx0 hy0).symm


end QOU.QBeta.FiveTwoDeformedSaddle
