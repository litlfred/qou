/-
  FROM A POINTWISE GAUSSIAN TO A GAUSSIAN SUM.

  Step 10 controls `log(g_{k'}/g_k)` against `tilt + quadratic` with an error
  that is uniform over the window.  This file does the two mechanical steps
  that turn that into a statement about `∑ g_k`:

    1. **Exponentiate.**  `|log(g_{k'}/g_k) − T| ≤ B` becomes
       `g_k·e^{T−B} ≤ g_{k'} ≤ g_k·e^{T+B}`.  Both directions, from one
       hypothesis.

    2. **Sum.**  Over any finite window `s`,
       `∑_{k'∈s} g_{k'} ≤ g_k·e^{B}·∑_{k'∈s} e^{T(k')}`, and the mirror
       lower bound with `e^{−B}`.

  `T` and `B` are left abstract — `T : ℕ → ℝ` any target and `B` any uniform
  error — so this file is independent of which expansion supplies them.  That
  is deliberate: the same lemmas will serve the tilted-Gaussian target of step
  10 and any sharper target that replaces it later.  Nothing here knows about
  `Λ`, the saddle, or `4₁`.

  What is NOT here: evaluating `∑_{k'∈s} e^{T(k')}`.  That is step 8's job
  (`abs_tsum_gaussian_sub_sqrt_le` and the tilted form), and it needs the
  window extended to all of `ℤ` plus a tail bound — which is step 5's job.

  -- Ref: [leitner2026] QOU/Knot/KashaevRatioExpansion.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianThetaBound.lean

Archimedean step: T2 sum_kashaevProd_window_sandwich (the window sum sandwiched by its log bounds).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `kashaevProd_eq_mul_exp`. The remaining 4 statement(s) of this file are one per module in the `KashaevWindowSum/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.SumKashaevProdWindowSandwich` for all of them. -/

open Real

/-- `g_{k'} = g_k · e^{log g_{k'} − log g_k}` — the identity the whole file
rests on, and the only place positivity of both terms is used. -/
theorem kashaevProd_eq_mul_exp {N k k' : ℕ} (hkN : k < N) (hk'N : k' < N) :
    kashaevProd N k'
      = kashaevProd N k
        * Real.exp (Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) := by
  have hpos := kashaevProd_pos hkN
  have hpos' := kashaevProd_pos hk'N
  rw [Real.exp_sub, Real.exp_log hpos', Real.exp_log hpos]
  field_simp


end QOU.Knot.FigureEightVolume
