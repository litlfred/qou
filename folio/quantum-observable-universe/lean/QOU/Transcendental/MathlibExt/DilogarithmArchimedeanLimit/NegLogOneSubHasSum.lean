import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.LogNegFactorSplit
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Tactic

/-!
# `DilogarithmArchimedeanLimit`, step 2 of 7: `neg_log_one_sub_hasSum`

Split from `QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 neg_log_one_sub_hasSum
-/

namespace QPochhammer

/-! ## Part A primitives — the sub-unity reduction (`x ∈ (0,1)`, `q ∈ (0,1)`)

The elementary (sub-unity) direction of `conj:dilogarithm-archimedean-limit`.
These are the **sorry-free algebraic steps** that turn `log Φ_n(x; q)` into the
per-factor `-log(1 - x qᵏ)` series; each factor then expands via the classical
`-log(1 - y) = Σ_{m≥1} yᵐ/m` power series (Mathlib `hasSum_pow_div_log`).  The
remaining input of Part A — the *uniform / Tauberian* exchange of the `q → 1⁻`,
`n → ∞` limit with the `m`-sum that produces `Li₂(x) = Σ x^m/m²` — is the
analytic core, still carried by the `ArchimedeanLimit` class (not discharged
here).  These primitives are the scaffolding that a proof of that exchange
builds on. -/

/-- **Per-factor log expansion.** Each Faddeev factor contributes the classical
    series `-log(1 - y) = Σ_{m≥1} yᵐ/m` for `|y| < 1` (Mathlib
    `hasSum_pow_div_log_of_abs_lt_one`).  Applied with `y = x qᵏ` this is the
    per-crossing term of the archimedean limit. -/
theorem neg_log_one_sub_hasSum {y : ℝ} (hy : |y| < 1) :
    HasSum (fun m : ℕ => y ^ (m + 1) / (m + 1)) (-Real.log (1 - y)) :=
  Real.hasSum_pow_div_log_of_abs_lt_one hy
end QPochhammer
