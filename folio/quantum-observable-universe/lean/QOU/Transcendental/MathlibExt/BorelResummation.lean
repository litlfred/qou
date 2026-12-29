/-
  Borel resummation — Mathlib-gap scaffold (bean el8w; epic 08a2).

  HONEST SCOPE. Full Borel resummation (Borel transform + Laplace sum +
  Watson's theorem / Nevanlinna–Sokal uniqueness) is NOT in Mathlib and is a
  major multi-file formalization, ultimately destined for upstream mathlib4.
  This file scaffolds the CORE in qou's `QOU/Mathlib/` gap-infra namespace:

    * the Borel transform COEFFICIENT a_n/n! and the partial Borel transform —
      with the defining MECHANISM proved sorry-free: Borel division tames
      factorial divergence (B[Σ n! z^n] has unit coefficients → geometric);
    * NEW (el8w tranche 2, PR #3683 pickup): the Nevanlinna–Sokal hypothesis
      half (i) proved sorry-free — every Gevrey-1 sequence (|a_n| ≤ C·A^n·n!)
      has an absolutely convergent Borel transform on the disc A·|z| < 1, with
      the quantitative bound C/(1 − A|z|); `BorelTransformConverges` is now
      inhabited on its whole natural hypothesis class (`Gevrey1`,
      `borelTransformConverges_of_gevrey1`, `abs_borelTransformValue_le_of_gevrey1`);
    * NEW (el8w tranche 3, `QOU/Mathlib/BorelLaplace.lean`): the Laplace
      TERM-WISE engine proved sorry-free — `∫₀^∞ e^{−t} tⁿ dt = n!`
      (`laplace_pow_eq_factorial`) and the per-term Borel recovery
      `∫₀^∞ e^{−t} (aₙ/n!)(z t)ⁿ dt = aₙ zⁿ` (`laplace_borel_term`): the Borel
      division by `n!` and the Laplace multiplication by `n!` cancel exactly,
      term by term;
    * NEW (el8w tranche 4, `BorelLaplace.lean`): the ∑↔∫ interchange proved
      sorry-free as **regularity** — `borelSum_eq_tsum`: on the disc of
      convergence (`∑ₙ|aₙ||z|ⁿ < ∞`) the Borel sum reproduces the ordinary sum,
      via `integral_tsum`. (The earlier "Gevrey-1 dominating bound" framing was
      corrected: for a DIVERGENT Gevrey-1 series the interchange fails —
      `∑ₙ∫|·| = ∞` — which is the Borel-plane Stokes obstruction itself.)
    * the Watson / Nevanlinna–Sokal UNIQUENESS half (the divergent case: Borel
      sum IS the asymptotic function) remains the genuine Mathlib gap — next
      el8w tranche. NEVER `sorry`-faked.

  Why QOU needs it: Ohtsuki's PROOF of the volume conjecture for the figure-
  eight (the Vol(4_1) saddle, QOU/Knot/FigureEightVolume.VolumeConjecture41)
  goes through Borel resummation of the asymptotic series of the Kashaev sum.
  UPDATE (2026-07-26): `VolumeConjecture41` itself is now DISCHARGED
  sorry-free by the elementary Riemann-sum squeeze
  (`QOU/Knot/FigureEightVolumeSqueeze.lean`, milestone qou-cpfn) — no Borel
  resummation was needed for the 4₁ root-of-unity sum. This file's engine
  remains motivated by the GENERAL volume conjecture and the exact/alien
  calculus program (bean el8w), where Borel-plane methods are load-bearing.

  Pure-ℝ analysis where the integral appears; the coefficient algebra is
  generic. § the hard theorems are explicitly conditional, never `sorry`-faked.

  -- Ref: [leitner2026] bean el8w — Borel resummation Mathlib-gap
-/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic
import QOU.MathlibExt.BorelCoeff

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace Borel

open scoped Nat
open Filter

/-- **Borel-transform convergence** — the first half of Borel summability, with
    genuine content: the partial Borel transforms `Σ_{n≤N}(aₙ/n!)zⁿ` converge as
    `N → ∞` to `value`. (The *second* half — the Laplace resummation
    `∫₀^∞ e^{−t} φ(z t) dt` and Watson / Nevanlinna–Sokal UNIQUENESS — is the
    substantial analysis NOT yet in Mathlib; it is documented in the file
    header as the gap, deliberately not stated with measure-theory imports
    absent from the cache, and NEVER `sorry`-faked.) -/
class BorelTransformConverges (a : ℕ → ℝ) (z : ℝ) : Prop where
  /-- the partial Borel transforms converge to some limit at `z`. -/
  converges :
    ∃ L : ℝ, Filter.Tendsto (fun N => partialBorel a N z) Filter.atTop (nhds L)

/-- The Borel-transform value at `z` (the limit), available once
    `[BorelTransformConverges a z]` is supplied. -/
noncomputable def borelTransformValue (a : ℕ → ℝ) (z : ℝ)
    [h : BorelTransformConverges a z] : ℝ := h.converges.choose

/-- The Borel transform indeed converges to `borelTransformValue`. -/
theorem borelTransform_tendsto (a : ℕ → ℝ) (z : ℝ) [h : BorelTransformConverges a z] :
    Filter.Tendsto (fun N => partialBorel a N z) Filter.atTop
      (nhds (borelTransformValue a z)) :=
  h.converges.choose_spec

/-! The coefficient `borelCoeff`, the partial sums `partialBorel`, their linearity and the
    Gevrey-1 term-wise bounds are finite statements; they live in `QOU.MathlibExt.BorelCoeff`
    (names unchanged). The convergence half above is this module's archimedean step. -/

end Borel
