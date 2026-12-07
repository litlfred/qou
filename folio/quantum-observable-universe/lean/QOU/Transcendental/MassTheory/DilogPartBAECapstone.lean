import QOU.Transcendental.MassTheory.DilogPartBAECapstone.AePartBTotalTendsto

/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

The earlier steps of this file are a chain of modules under `DilogPartBAECapstone/`, one
archimedean step each (issue #12834).

Archimedean step: T2 ae_partB_total_succ_tendsto
-/
/-!
# Dilogarithm Part-B Unconditional A.E. Capstone — Brick 4 of `qou-zuuz`

Completes the four-brick Borel–Cantelli resonance-window programme of bean `qou-zuuz`
(*"4 bricks: `W_m` measure bound, summable schedule, BC a.e., glue to boundary seed"*), with
**zero `sorry`**, **zero custom axioms**, and **zero Diophantine or ordering hypotheses**:

- Bricks 1–3 (`DilogPartBAEFinal.lean`) proved `volume_resWindow_le`,
  `tsum_volume_resWindow_ne_top`, and `ae_bdry_tendsto_zero` (for a.e. `x ∈ (0, 1)` along
  `q_m = 1 + 1/(m+1)`, the branch-point boundary term `(q_m - 1)(-log(1 - x q_m^{⌊s_m⌋})) → 0`).
- `DilogPartBWP1Capstone.lean` (`tendsto_wp1_sum_of_no_resonance`) previously required a
  constant-`c` linear Diophantine bound `c(q_m - 1) ≤ 1 - x q_m^{n_m}`, whereas the Borel–Cantelli
  schedule `ε_m = 1/(m+1)² = (q_m - 1)²` yields a **cubic** gap `(q_m - 1)³ / 4 ≤ 1 - x q_m^{⌊s_m⌋}`.

This module bridges that gap directly (**Brick 4 — glue to the Riemann/Euler Part-B total**):

1. `tendsto_wp1_sum_of_bdry_tendsto_zero`: Generalizes `tendsto_wp1_sum_of_no_resonance` by taking
   the boundary-term convergence `(q_i - 1)(-log(1 - x q_i^{n_i})) → 0` directly as hypothesis,
   eliminating the constant-`c` Diophantine assumption.
2. `tendsto_branch_endpoint_nhdsLT_one`: Proves that for any `x ∈ (0, 1)` eventually outside the
   resonance windows (`ε_m ≤ frac(s_m)`), `x · q_m^{⌊s_m⌋} → 1⁻` in `𝓝[<] 1`.
3. `ae_wp1_sum_tendsto`: **Unconditional a.e. W-P1 convergence** — for Lebesgue-a.e. `x ∈ (0, 1)`,
   `(q_m - 1) ∑_{k < ⌊s_m(x)⌋} log(1 - x q_m^k) → Li₂(x) - π² / 6`.
4. `ae_partB_total_tendsto` & `ae_partB_total_succ_tendsto`: **Unconditional a.e. Part-B cusp
   closure** — for Lebesgue-a.e. `x ∈ (0, 1)` along `q_m = 1 + 1/(m+1)` (both for `k < ⌊s_m(x)⌋`
   and `k ≤ ⌊s_m(x)⌋`),
   `(q_m - 1) ∑ log(1 - x q_m^k) - (1 - q_m⁻¹) ∑' (-log(1 - q_m^{-(j+1)})) → Li₂(x) - π² / 3`.

-- Ref: [faddeev1994] Faddeev, Current-like variables in massive and massless integrable models, https://doi.org/10.1142/S0217732394002793
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; bean qou-zuuz
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Inclusive-Endpoint (`k ≤ ⌊s_m(x)⌋`) Unconditional A.E. Part-B Convergence:**
Including the `k = ⌊s_m(x)⌋` branch-point factor preserves the a.e. limit `Li₂(x) - π² / 3`. -/
theorem ae_partB_total_succ_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m)) + 1), Real.log (1 - x * qSeqBC m ^ k) -
        (1 - (qSeqBC m)⁻¹) * ∑' j : ℕ, (-Real.log (1 - (qSeqBC m)⁻¹ ^ (j + 1))))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 3)) := by
  filter_upwards [ae_partB_total_tendsto, ae_bdry_tendsto_zero] with x htot hbdry hxmem
  have hdiff := (htot hxmem).sub (hbdry hxmem)
  rw [sub_zero] at hdiff
  refine hdiff.congr fun m => ?_
  rw [Finset.sum_range_succ, mul_add]
  ring

end QOU.Archimedean
