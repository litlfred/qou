---
$schema: folio-memory/v1
id: do-not-read-a-radius-of-convergence-off-a-truncated-coefficient-sequen
label: trap
summary: "do NOT read a radius of convergence off a truncated coefficient sequence"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Measured 2026-09-03 (bean `qou-i719`), and it produced two wrong conclusions in a
row before the exact rational function settled it.

The Markov trace difference `Δtr` is **exactly rational**: `Δtr·(1+q²)ⁿ` is a
Laurent polynomial (deuteron: degrees −23…33, interpolated from 57 exact
evaluations and validated on held-out points). So the only poles are `q = 0` and
`q = ±i`, and the radius in `ε = q−1` is **exactly 1**.

But the order-23 pole at `ε = −1` makes `c_k ~ C(k+22, 22)` — polynomial growth of
degree 22, indistinguishable from exponential over the first few dozen orders:

- **root test** `|c_k|^{−1/k}` at k = 26 gives **0.40**, wrong by 2.5×;
- **ratio test** gives 0.50–0.60, also wrong;
- reading the *first three* coefficients (1/8, 19/8, 357/32) suggests 0.05–0.2,
  which would say the series diverges at `ε₀ = 0.11`. It converges fine.
- the partial sums at `ε = 1/2` **grow** with k out to k = 26, which reads as
  divergence. The terms `C(k+22,22)/2^k` peak at `k ≈ 22/ln2 ≈ 32`; truncation
  sampled the rising side of a hump.

**Rule:** get the rational function (interpolate and validate on held-out points),
or bound the pole order, before asserting anything about convergence. A high-order
pole is common here — every letter contributes negative powers of `q`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/exact-series-route.md` (owner card "Traps and stable facts only")._
