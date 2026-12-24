/-
  Λ AT THE SADDLE, TO SECOND ORDER — the Hessian, with an explicit remainder.
  Bean `qou-fybg`, step 2.

  WHAT THIS PROVES.  With `θ* = 5π/6` (the solution of `2 sin θ = 1` in
  `(π/2, π)`, which `KashaevArgmax` shows is where the Kashaev terms peak),

      | Λ(θ) − ( Λ(θ*) + (√3/2)·(θ − θ*)² ) |  ≤  M·|θ − θ*|³/6

  whenever `1/sin²` is bounded by `M` between the two points.  The linear term
  is ABSENT — not dropped, but zero: `Λ′(θ*) = −log(2 sin θ*) = −log 1 = 0` is
  exactly the saddle condition.  The quadratic coefficient is
  `Λ″(θ*)/2 = −cot(θ*)/2 = √3/2`, so the Hessian of the Kashaev exponent
  `−(2N/π)Λ` at the saddle is `−(2N/π)·√3` — the `|cot θ*|` that
  `c_σ = 2 sin θ* · |cot θ*|^{−1/2}` and `|τ_DG| = |cot θ*|/2` are built from.

  WHY IT IS SEPARATE FROM THE `s_k` EXPANSION.  `kashaev_log_sum_asymptotic`
  approximates a SUM by an integral; this expands the resulting SMOOTH function
  about its maximum.  They are independent steps with independent error terms,
  and combining them is what step 3 (the Gaussian sum) needs.

  THE DERIVATIVE CHAIN, all already in this corpus:

      Λ′  = −log(2 sin)        hasDerivAt_Lob            (Archimedean/…)
      Λ″  = −cot               hasDerivAt_log_two_sin    (MathlibExt/Trapezoid…)
      Λ‴  = 1/sin²             hasDerivAt_cos_div_sin    (same)

  and the Taylor step itself is `MathlibExt.abs_taylor_two_le`.

  -- Ref: [leitner2026] QOU/MathlibExt/TaylorRemainder.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevArgmax.lean
  -- Ref: [leitner2026] QOU/OneLoopPrefactorInvariance.lean
-/
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.TaylorRemainder
import QOU.Transcendental.MathlibExt.TaylorRemainder.AbsTaylorTwoLe
import QOU.Transcendental.MathlibExt.TrapezoidRule

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 1 — the derivative chain for `Λ` 

Archimedean step: T3 hasDerivAt_Lob_deriv. The other statements are one per module in the `LobTaylorSaddle/` chain; import `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.AbsLobTaylorSaddle` for all of them.
-/

/-- `Λ″(t) = −cot t` on `(0, π)`. -/
theorem hasDerivAt_Lob_deriv {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt (fun s => -Real.log (2 * Real.sin s))
      (-(Real.cos t / Real.sin t)) t :=
  (MathlibExt.hasDerivAt_log_two_sin
    (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hπ))).neg

end QOU.Knot.FigureEightVolume
