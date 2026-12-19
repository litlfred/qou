# Preregistration: dn2m stage 1‴, convergence for the particle numbers M = 128..160 (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543). This is pure convergence work under the owner's standing rule, as requested by the coordinator. It is not a personal tap, and nothing is adopted.
- **Why, and a correction.** Stage 1″ assumed that stage 3's unconverged particle numbers were the light ones, `M < 70`. That was wrong. Stage 1″ found `M = 49..69` converged at `N* = 21`. `S_full`'s particle numbers run from 49 to **160**. Stage 1′ certified `M = 70..127`. So the uncertified set is `M = 128..160` (33 values): the neutron numbers of the heaviest emitters.
- **Unchanged from stage 1″** (and so from stage 1′):
  - the operator: κ = 1, `P₂(ρ²Y₄₀)`, `C_K`, `D = 11/500`;
  - the grid;
  - Strutinsky order 6 at width 1.20;
  - the rule: two consecutive steps below 1 keV;
  - the cap `N_cap = 32`, never raised;
  - the plateau check S3.
- **Changed:** `M = 128..160`. keV is converted at `ħω₀(100) = 9.3128964151 MeV`, the same conservative conversion as stage 3's certificate. Every nuclide with `N ≥ 128` has `A > 200` and a smaller `ħω₀`.
- **Outcome (written before any run):**
  - Passes if `N* ≤ 31` and S3 passes.
  - Refuted (a) if the cap is reached; refuted (b) if S3 fails.
  - Expected: higher Fermi levels need more shells, so `N*` is expected above 23, perhaps 26–30. The cap may be reached. Estimate only.
- Once 1‴ is done, a stage-3 rerun at the `N_max` that certifies all of `M = 49..160` can be preregistered. Nothing is adopted either way.
