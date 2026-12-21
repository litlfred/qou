/-
  Certified rational bounds on the Catalan constant `G = Cl₂(π/2)` — the
  Borromean volume-value companion of `ClausenValueBounds` (bean qou-8gv9,
  milestone qou-jpwy).

  The Borromean binding scale rides on `Vol(𝓑₃) = 8G = 8·Cl₂(π/2)`
  (`Catalan_constant` / `Vol_Borromean` carriers in the Clausen filler;
  `binding-scale-catalan`). Same skeleton as `ClausenValueBounds`, at `π/2`
  instead of `π/3`: the period-4 pattern `sin(kπ/2) ∈ {1, 0, −1, 0}` makes
  the 24-term partial sum an EXACT rational (no `√3` here), the crude
  telescoping tail gives `≤ 1/24`, and the certified intervals follow:

    * `abs_Catalan_sub_le`      — `|G − 102476291858462752/111983464450883025| ≤ 1/24`
    * `abs_Catalan_sub_decimal_lt` — `|Catalan_constant − 0.9159655942| < 1/20`
    * `abs_Vol_Borromean_sub_lt`   — `|Vol_Borromean − 7.3277247534| < 2/5`

  Tightening: longer partial sum + alternating-series tail (the `π/2` series
  is genuinely alternating, so the tail is first-omitted-term small) — same
  skeleton, follow-up material.

  Archimedean (ℝ).

  -- Ref: [zagier1986] DOI 10.1007/BFb0084581
  -- Ref: [leitner2026] binding-scale-catalan
-/

import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.AbsVolBorromeanSubLt
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!

This file is split into a chain under `CatalanValueBounds/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
