# Reading H: deformation term as a cost (2026-12-26)

Written and pushed before the run. Probe only; nothing wired. Issue #19860, PR #19861. Coordinator relay
13:57Z: run "the one untested variant, the deformation term as a cost, as a final preregistered arm".

Same numerics as amendment A1 (`PREREGISTRATION_A1.md`): full levels at N_max 20 checked against 18,
matched N ≤ 12 reference, the same validity limits (V1 ≤ 10⁻⁶ ħω, V2 ≤ 10⁻⁴ ħω over the whole grid).
A1's V2 missed at β = 0.6 (1.43·10⁻⁴); the same check is applied unchanged, so if it misses again this run
is void too and is reported as void.

**H:** as F, with the producer's deformation term entering as a cost for every nuclide with Z ≤ 28 or
N ≤ 28: `tot_def_sh = max(sh_sph, sh_d − db_def)`. Elsewhere production is unchanged. This is the
shell-correction-method sign (Strutinsky 1967; Brack et al. 1972: the liquid-drop deformation energy is a
cost). The `max` with the spherical entry is the producer's own combination and is kept.

Predictions (informed by A1's results, which I know):
- H1. V1 passes; V2 misses at β = 0.6 as in A1 (the run is then void).
- H2. H fails the pass test (Q median, proton-magic and binding against production).
- H3. Binding median of H is worse than G's (0.631 %), because the cost pushes light nuclei to the spherical
  entry, which underbinds at mid-shell.

Scope (a). A failed prediction is reported.
