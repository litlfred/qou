import QOU.Transcendental.Bridges.Liouville.DigitTowerValue.PiOneIffTranscendental
import QOU.Core.DigitTower
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.Transcendental.Liouville.Basic
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Localization.FractionRing

/-!
# QOU.Transcendental.Bridges.Liouville.DigitTowerValue — the real place of a digit tower

Owner, 2026-12-04 (Carl): "if P=NP then some # is algebraic, if != then
transcendental"; "just formalize in lean over any comm ring R". Family
`Bridges/Liouville/` (encoding numbers), its own sub-KG with no governing
conjecture.

The algebraic half is `QOU.Core.DigitTower`, over any commutative ring. This
file is the one archimedean step: the digit tower at `t = 1/10` over `ℚ`, with
tail rate `2 · 10^{-(n+1)!}`, realised in `ℝ` by
`QOU.Transcendental.Realisation.CutRealisation.value`.

## Human-readable statements

For a digit sequence `d : ℕ → Bool`, let `liouvilleValue d = Σ_{n : d n} 10^{-n!}`
(the real value of the tower; `liouvilleValue`, with `tendsto_stage` saying the
stages converge to it in Mathlib's sense).

* If `d` is eventually zero, `liouvilleValue d` is rational
  (`exists_rat_eq_of_eventuallyZero`).
* If `d` is not eventually zero, `liouvilleValue d` is a Liouville number
  (`liouville_of_not_eventuallyZero`: for every `n` the rational stage
  `a/10^{N!}` with `N = n+1` satisfies `0 < |x − a/b| < 1/b^n`), hence
  transcendental over `ℤ` and over `ℚ` (Mathlib `Liouville.transcendental`),
  and `LiouvilleWith p x` for every real exponent `p`.
* **Dichotomy.** `IsAlgebraic ℚ (liouvilleValue d) ↔ EventuallyZero d`, and
  `Transcendental ℚ (liouvilleValue d) ↔ ¬ EventuallyZero d`
  (`isAlgebraic_iff_eventuallyZero`, `transcendental_iff_not_eventuallyZero`).
  Algebraic, rational, and "finitely many digits" coincide for these numbers.

No `sorry`, no axiom, no empirical input.

This file is split into a chain under `DigitTowerValue/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
