# Preregistration: dn2m stage 1″, convergence for the particle numbers M = 49..69 (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543).
- **Request.** This is pure convergence work, asked for by the project coordinator under the owner's standing rule "derive what you can". It is not a personal tap, and nothing is adopted.
- **Why.** Stage 3 found the stage-1′ spectrum converged only for `M = 70..127`. For its particle numbers it gave `max |δe(24) − δe(23)| = 3.93 keV` at `ħω₀(100)`. The lighter particle numbers in `S_full` are `M = 49..69` (21 values).
- **Unchanged from stage 1′** (`PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md`):
  - the operator: κ = 1, `P₂(ρ²Y₄₀)`, `C_K`, `D = 11/500`, volume conserving;
  - the 174-point grid;
  - Strutinsky order 6 at width 1.20;
  - the rule: the first `N ≥ 13` with `Δ(N) < 1 keV` and `Δ(N + 1) < 1 keV`, scanned in stage 1′'s order;
  - the cap `N_cap = 32`, never raised;
  - the plateau check S3 (≥ 95 % of pairs with an order-6 plateau through 1.2).
- **Changed:** the particle numbers are `M = 49..69`, and keV is converted at `ħω₀(100) = 9.3128964151 MeV`, where `A = 100` is the smallest `A` in `S_full`.
- **Outcome (written before any run):**
  - Passes if `N* ≤ 31` and S3 passes. A stage-3 rerun at `N_max = max(24, N* + 1)` could then be preregistered.
  - Refuted (a) if the cap is reached; refuted (b) if S3 fails.
  - Expected: smaller `M` has lower Fermi levels, so the levels of the added shells sit further above it. The stage-3 value of 3.93 keV is larger only because of the larger `ħω₀(100)` and the order-6 tails. Convergence is expected near `N* ≈ 25–28`. This is an estimate.
- The D sensitivity is not repeated.
