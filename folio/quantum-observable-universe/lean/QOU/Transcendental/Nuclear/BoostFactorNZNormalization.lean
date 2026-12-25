/-
  The c₃ boost-rapidity enhancement factor `c = √A` and the Neumann–Zagier ½
  potential normalization — the STRUCTURAL identity underlying the clean value
  `A = 2` (`c = √2`).

  CONTEXT (bean qou-iyj5 / PR #4515; audit
  docs/audits/2026-08-01-c3-boost-factor-nz-half-normalization-and-precision-ceiling.md).
  PR #4515 measured, via the EXACT figure-8 complex volume, that the muon bar-odd
  leak needs an effective boost `Re u = c·ln q₀` with `c = √A ≈ 1.4305`, `A ≈ 2.054`,
  because `Im 𝔙₄₁(u) = κ_pot·(Re²u − Im²u)` with the Lean-exact POTENTIAL coefficient
  `κ_pot = √3/4` (`QOU.Knot.FigureEightComplexVolume.cuspModulus`) and `Re u = ln q₀`
  gives only `A = 1`.

  THE STRUCTURAL IDENTITY (this file). The figure-8 cusp SHAPE and the NZ complex-
  volume POTENTIAL coefficient differ by EXACTLY the Neumann–Zagier ½:
        κ_shape = √3/2 = sin(π/3) = Im(e^{iπ/3}),
        κ_pot   = √3/4 = ½·κ_shape        (the ½ = NZ potential normalization),
        κ_shape / κ_pot = 2               (EXACTLY).
  Since `Im 𝔙` is QUADRATIC in `Re u`, an observable carrying the cusp-SHAPE quadratic
  form `κ_shape·(Re u)²` rather than the NZ-POTENTIAL form `κ_pot·(Re u)²` has
        A = κ_shape / κ_pot = 2  (exact),   c = √A = √2,
  with NO free parameter. This REDUCES the opaque `O(1)` factor `c ≈ 1.4305` to a single
  named, binary, falsifiable normalization question: does the bar-odd leak carry the NZ ½?

  ANTI-FIT / ANTI-LAUNDERING (STRICT). This file states the EXACT factor and the
  conditional boost identity ONLY. It does NOT assert that the physical bar-odd leak `S`
  carries `κ_shape` (that is the OPEN sub-obstruction, bean qou-yh67) — asserting it to
  force `A = 2` would be a fit. Nothing here inverts `Q_β`/CODATA; no
  `SDeformedVolumeChannel` instance is produced; the `A = 2` value is the clean CANDIDATE,
  consistent with the amplified readout `2.054` within the (large) precision ceiling
  measured by the companion probe. The theorems below are unconditionally true arithmetic
  facts about the two cusp constants — falsifiable (e.g. `κ_shape/κ_pot` could have been
  any value; it is exactly 2) and content-bearing, not tautologies.

  Base ring: genuinely archimedean (`Real.sqrt`, `Real.sin`) — §7c-correct `ℝ`.

  -- Ref: [leitner2026] docs/audits/2026-08-01-c3-boost-factor-nz-half-normalization-and-precision-ceiling.md
  -- Ref: [leitner2026] conj:binding-qbeta-complex-volume; PR #4515 (qou-iyj5)
  -- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-/
import QOU.Transcendental.Nuclear.BoostFactorNZNormalization.BoostFactorSqrtTwo
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!

This file is split into a chain under `BoostFactorNZNormalization/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
