# Amendment A1 and reading G: full deformed levels, rerun (2026-12-26)

Written and pushed before the rerun. Probe only; nothing is wired. Issue #19860, PR #19861.
Coordinator relay 13:37Z: "write the amendment (matched reference levels, N_max 18 vs 20) and rerun.
Also preregister a test of the double-counting idea, removing production's deformation gain when the
full-level shell correction is used."

**This amendment is written after the void run was read.** Its numerical results (indicative
separation, scored F) are known to me, so the predictions below are informed by them; only the checks
and the new reading G are untested. The original preregistration (`PREREGISTRATION.md`) is unchanged.

## What A1 changes (numerics only)

1. **N_max 20, checked against 18** (was 14 against 16). V2 limit unchanged: max |Δδe| ≤ 10⁻⁴ ħω over
   the whole grid (−0.40…0.60) and M ≤ 28.
2. **Matched reference levels.** The first-order and spherical reference level set is extended from the
   producer's 98 doublets to every subshell with oscillator number N ≤ 12, with the producer's own
   centroid (`twice_nilsson_centroid` at its C_K, D_Thomas) and its own first-order splitting formula
   (N + 3/2)·√(5/4π)·(3(2r+1)² − 4Ω²)/(4Ω² − 1). The top of this set sits about 8 ħω above the highest
   Fermi level used (M = 28), where the order-6 weight is below 10⁻²⁰. V1 limit unchanged: full levels
   at β = 0 against this reference, ≤ 10⁻⁶ ħω for M ≤ 28.
3. The spherical entry of readings F and G is the full levels at β = 0 (equal to the reference within
   V1), so both entries come from one level set.
4. First-order values are computed only where they are used (the C-FO comparison and the per-M table at
   the producer's median β), not on the whole grid.

Separation criteria (C-FO, C-β) and the pass test are those of `PREREGISTRATION.md`, unchanged.

## Reading G: no deformation gain where the full levels are used

Production combines `tot_def_sh = max(sh_sph, sh_d + db_def)`. Here `db_def` is the producer's
quadrupole-plus-hexadecapole deformation term `(Y₂₀/2)·C₂·β² + (Y₄₀/2)·C₄·(β₄·comp)²`, with liquid-drop
stiffnesses C₂, C₄, and it is **added** to binding. In the shell-correction method (Strutinsky 1967; Brack
et al. 1972) the energy at deformation is the macroscopic deformation energy, a cost, plus the shell
correction at that deformation; there is no separate deformation gain. When the shell entry already
comes from the deformed levels, adding `db_def` as a gain plausibly counts the deformation twice.

**G:** as F, and `tot_def_sh = max(sh_sph, sh_d)` (no `db_def`) for every nuclide with Z ≤ 28 or N ≤ 28,
i.e. wherever at least one species uses the full levels. Elsewhere production is unchanged. The sign
convention for a macroscopic cost (subtracting `db_def`) is a further choice and is **not** tested here.

## Predictions

- P1. V1 and V2 pass (if either fails, the rerun is void and is reported as void).
- P2. C-FO supported; C-β not supported (as in the void run).
- P3. F fails the pass test.
- P4. G has a lower binding median than F.
- P5. G fails the pass test (Q median not below production's).

Scope (a). A failed prediction is reported.
