import QOU.Transcendental.Core.JacobiThetaLocatedCut.JacobiThetaImConvergesTo
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# The Jacobi theta series as a located cut, with an explicit geometric rate

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler step of brief S-CV, drained by
`scripts/coev-routing-audit.py`.

`θ(t; q) = ∑_{k ∈ ℤ} (−1)^k q^{k(k+1)/2} t^k` (`MathlibExt.QPochhammerTheta.jacobiTheta`)
is a two-sided `tsum` over `ℂ`. For `t ≠ 0` and `0 < ‖q‖ < 1` the quadratic
exponent beats `t^{±k}` past an explicit index `K`, after which every term is at
most `‖q‖^m` (the same domination as `jacobiThetaTerm_summable`). Hence:

* `norm_partial_sub_tsum_le`: an `ℕ`-series dominated by `r^m` past `K` has
  `‖∑_{k<n} a k − ∑' a‖ ≤ r^{n−K}/(1−r)` for `n ≥ K`;
* `jacobiTheta_re_convergesTo`, `jacobiTheta_im_convergesTo`: the real and
  imaginary parts of the symmetric partial sums
  `S_n = ∑_{k<n} (term k + term (−k−1))` give located cuts containing
  `Re θ` and `Im θ` (`QOU.Core.CutLimit.ConvergesTo`), with modulus read off the
  geometric rate.

No `[Coev E]`, no `axiom`, no empirical value.

This file is split into a chain under `JacobiThetaLocatedCut/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
