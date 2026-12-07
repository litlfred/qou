import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoBoundaryRefute

/-!
# Dilog Part-B W-P1 — refutation of the UNCONDITIONAL joint boundary limit (scope-(b))

The joint W-P1 capstone (`tendsto_wp1_sum_of_no_resonance`, #4270) proves W-P1 convergence
*conditionally* on a Diophantine no-resonance bound `c(q−1) ≤ 1−x·qⁿ`.  This file proves
that hypothesis is **necessary**: the *unconditional* joint boundary limit
`(q−1)·log(1−x·qⁿ) → 0` is **false**, by exhibiting an explicit counter-sequence along which
the boundary term converges to a nonzero value (`log x ≠ 0`).  A scope-(b) refutation
(AGENTS.md §"Before declaring refuted"): a *proved* obstruction with a named witness.

## The counter-sequence

For fixed `x ∈ (0,1)`, `L := log(1/x) > 0`,

`q_m := exp(L / (m + e^{−m}))`,   `n_m := m`.

Then `1 < q_m`, `q_m → 1⁺`, and `x·q_m^m = exp(−β_m) → 1⁻` with
`β_m := L·e^{−m}/(m+e^{−m}) → 0`, yet the boundary term does **not** vanish:

`(q_m − 1)·log(1 − x·q_m^m)  ⟶  log x  ≠  0`.

The proof factors the term as `A_m · B_m` with

* **(A)** `A_m := m·(q_m − 1) → L`  (squeeze: `t ≤ eᵗ − 1 ≤ t·eᵗ` at `t = L/(m+e^{−m})`, both
  ends `·m → L`);
* **(B)** `B_m := log(1 − x·q_m^m)/m → −1`  (`δ_m = 1 − e^{−β_m} ∈ [β_m e^{−β_m}, β_m]`, so
  `log β_m − β_m ≤ log δ_m ≤ log β_m`, and `log β_m/m = log L/m − 1 − log(m+e^{−m})/m → −1`).

Then `A_m · B_m → L·(−1) = −L = log x`, and uniqueness of limits gives `↛ 0`.

## Base ring (§7c)

Archimedean throughout (`ℝ`): `Real.exp`, `Real.log`, `atTop` limits.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; docs/coordination/dilog-part-b-cusp-attack.md (2026-07-25 counter-sequence); bean qou-jplv

The earlier steps of this file are a chain of modules under `DilogPartBWP1Refutation/`, one
archimedean step each (issue #12834).

Archimedean step: T2 not_tendsto_boundary_zero
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **Refutation of the unconditional joint boundary limit (scope-(b)).**  The limit
    `(q−1)·log(1−x·qⁿ) → 0` is FALSE: along the explicit counter-sequence `q_m`, the boundary
    term converges to `log x ≠ 0` (`tendsto_boundary_refute`), so by uniqueness of limits it
    does not converge to `0`.  This proves the Diophantine no-resonance hypothesis of
    `tendsto_wp1_sum_of_no_resonance` (#4270) is **necessary**. -/
theorem not_tendsto_boundary_zero (hx0 : 0 < x) (hx1 : x < 1) :
    ¬ Tendsto (fun m : ℕ => (qSeq x m - 1) * Real.log (1 - x * (qSeq x m) ^ m))
        atTop (𝓝 0) := by
  intro hcontra
  have huniq := tendsto_nhds_unique (tendsto_boundary_refute hx0 hx1) hcontra
  have hlogx : Real.log x < 0 := Real.log_neg hx0 hx1
  linarith [huniq]

end QOU.Archimedean
