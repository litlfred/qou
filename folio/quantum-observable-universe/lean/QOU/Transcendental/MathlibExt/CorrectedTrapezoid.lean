/-
  The CORRECTED trapezoid rule — order-2 Euler–Maclaurin, `qou-mlgp` (A) gap 1.

  WHAT THIS IS.  `QOU/MathlibExt/TrapezoidRule.lean` gives the order-1 rule,

      ∫_a^b f = (h/2)(f a + f b) − ½∫ (x−a)(b−x)·f″,      h := b−a

  with an `O(h³)` per-cell error.  This file gives the next order, the rule that
  Euler–Maclaurin actually needs:

      ∫_a^b f = (h/2)(f a + f b) − (h²/12)·(f′ b − f′ a)
                  + (1/24)·∫_a^b (x−a)²(b−x)²·f⁗(x) dx

  exact for every `f ∈ C⁴`, with per-cell error `≤ h⁵·sup|f⁗|/720`.  The
  `−(h²/12)(f′(b) − f′(a))` term is exactly the Euler–Maclaurin `B₂` correction,
  and it TELESCOPES when the cells are summed — which is the entire reason the
  `qou-mlgp` (A) expansion has a `−(π/12N)·cot θ` term and no others below
  `O(1/N³)`.

  THE SAME ONE-FTC TRICK, ONE DEGREE UP.  Write `u := x−a` and take the kernel
  `w = u²(u−h)² = u⁴ − 2h·u³ + h²·u²`, whose double roots at both ends kill the
  first two boundary terms.  Its derivatives are

      w′  = 4u³ − 6h·u² + 2h²·u          w′(a) = w′(b) = 0
      w″  = 12u² − 12h·u + 2h²           w″(a) = w″(b) = 2h²
      w‴  = 24u − 12h                    w‴(a) = −12h,  w‴(b) = 12h
      w⁗  = 24

  and then

      F := w·f‴ − w′·f″ + w″·f′ − w‴·f       satisfies      F′ = w·f⁗ − 24·f

  since every cross term cancels against its neighbour.  One application of the
  FTC gives `∫(w f⁗ − 24 f) = F(b) − F(a) = 2h²(f′b − f′a) − 12h(f a + f b)`,
  and dividing by `24` is the identity.  No integration by parts is performed at
  all, let alone four times.

  WHAT THIS COMPLETES.  With this, every analytic ingredient `qou-mlgp` (A)
  named is in place: the reflection, the trapezoid identity AND bound, the exact
  removal of the `j = 0` singularity, Robbins' Stirling bounds on both sides,
  and now the order-2 correction whose `B₂` term is the `−(π/12N)cot θ` being
  chased.  What remains is assembly — summing this over the `k` cells of
  `logSinc` and combining with the split — not a missing piece of analysis.

  MATHLIB HAS NEITHER RULE, nor any quadrature at all.  See the header of
  `TrapezoidRule.lean`.

  -- Ref: [leitner2026] QOU/MathlibExt/TrapezoidRule.lean        (the order-1 case)
  -- Ref: [leitner2026] QOU/Knot/KashaevEndpointSplit.lean       (what consumes this)
  -- Ref: [leitner2026] computations/probes/kashaev_endpoint_split_probe.py
-/
import QOU.Transcendental.MathlibExt.CorrectedTrapezoid.IntegralEqCorrectedTrapezoidSubDeriv2
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!

This file is split into a chain under `CorrectedTrapezoid/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-! ### The `g″`-form error bound, driven by OSCILLATION rather than a sup

Combining the three previous results — the exact order-2 identity, the reduction
`∫ w·g⁗ = ∫ w″·g″`, and `∫ w″ = 0` — the per-cell error is controlled by the
OSCILLATION of `g″` on the cell, not by `sup|g⁗|`.  That is what lets the cells
telescope when `g″` is monotone.
-/

/-- `|w″| ≤ 2(b−a)²` on `[a,b]`.  Writing `u = x−a` and `h = b−a`,
`w″ = 12u² − 12hu + 2h² = 12(u − h/2)² − h²`, which on `u ∈ [0,h]` ranges over
`[−h², 2h²]`. -/
theorem abs_weight_sq_deriv2_le {a b x : ℝ} (_hab : a ≤ b) (hx : x ∈ Set.Icc a b) :
    |12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2|
      ≤ 2 * (b - a) ^ 2 := by
  rw [Set.mem_Icc] at hx
  rw [abs_le]
  constructor <;>
    nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2),
      sq_nonneg (b - a), sq_nonneg (2 * x - a - b)]
end MathlibExt
