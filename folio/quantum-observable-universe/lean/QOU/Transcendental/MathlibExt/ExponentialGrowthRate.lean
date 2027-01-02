import QOU.Transcendental.MathlibExt.ExponentialGrowthRate.TendstoLogDivOfSandwichConst
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.MathlibExt.ExponentialGrowthRate — asymptotics that survive `(1/N)·log‖·‖`

Bean `qou-mlgp` **Gap 5**.

## Why this is the right first brick

Every volume-conjecture instance has the same shape. Some hard analysis — steepest
descent, Poisson summation — produces an asymptotic expansion

    `⟨K⟩_N = e^{Nζ} · N^{p} · ω · (1 + o(1))`,

and the conjecture is then read off its **exponential growth rate**,

    `(2π/N) · log‖⟨K⟩_N‖ → 2π · Re ζ = Vol(K)`.

The second step is not the hard analysis, and it should not be re-done per knot. It is
one fact — *a sub-exponential factor cannot change an exponential growth rate* — and
Mathlib does not have it in usable form.

That separation is what makes the "shrink the axiom" strategy pay: it moves everything
except the expansion itself out of the assumed input. See
`QOU.Archimedean.FiveTwoOhtsukiBridge`, where the entire content of part (C) is
`tendsto_log_norm_div_of_tendsto_one` below.

## What is here, and what is deliberately not

* `tendsto_log_norm_sub_div_atTop` — asymptotic equivalence preserves the growth rate.
* `tendsto_log_norm_model` — the growth rate of `e^{Nζ}·N^p·ω` is `Re ζ`, for any `p`
  and any `ω ≠ 0`. This is where `N^p` is shown not to matter, via
  `Real.isLittleO_log_id_atTop`.
* `tendsto_log_norm_div_of_tendsto_one` — the two composed, which is the statement a
  volume-conjecture bridge actually consumes.

**Not** here: anything that would *produce* such an expansion. Steepest descent and
stationary phase are absent from Mathlib entirely (measured: `grep -ril "steepest
descent\|stationary phase\|Laplace"` over the pinned rev `f897ebcf` returns nothing),
and building them is the expensive part of Gap 5. This file is the part that does not
need them, isolated so the cost of the part that does is visible.

Archimedean (ℝ, ℂ).

This file is split into a chain under `ExponentialGrowthRate/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
