# Preregistration: discrete-graph ladder (test b) and shell ablation for A > 20 (test c)

Written before any number of either test is computed. Scope (a): "this construction, tried as stated, does or does not do X". Nothing is wired,
nothing is Derived, AME2020 is the comparison boundary only, no empirical value enters a derivation. mpmath/arb only (no float64), precision set
through `set_compute_dps`. Origin: an externally pasted analysis (author unknown), reviewed in qou#12285. Review document:
docs/audits/2026-12-06-review-of-pasted-binding-analysis.md.

Population and columns: the 2542 AME2020 rows of `computations/probes/binding_error_budget/rows_cache.json` (PR 12236 population), corpus Coulomb column
`coulomb_energy_mev(Z, A)` default cell (the cached `Cc`), production shell as cached. Arm LE is exactly arm `LE` of
`computations/probes/ladder_plus_edge_share/ladder_plus_edge_share_probe.py` (PR 12275, uncapped share s = z_D^(n_t/n_e), continuum ladder
d_A = 8 eps_F/(3A)); the probe must first reproduce its published numbers (mean 3.43 %, weighted 1.98 %, light 27.3 %) or this test stops.

## Test (b): replace the continuum spacing by the spectrum of the actual contact graph
G_A is the contact graph (FCC sites at squared distance 2) on the first A sites of the production radial ordering `build_fcc_shell_ordering(layers=False)`;
its edge count must equal the cached n_e for every A (else stop). Single-particle levels: eigenvalues mu_0 <= mu_1 <= ... of a matrix M on G_A, times the
scale s0 = (hbar c)^2 / (4 m_N b^2), b = (3/2) R0_FM the nearest-neighbour bond length of the same FCC radius law as eps_F. Reason for s0: the corpus
lattice Laplacian L = 12 I - Adj has continuum limit 2 b^2 k^2 (docs/audits/2026-12-03-coulomb-error-cartan-and-graph-circuit.md H1), so
s0 L -> hbar^2 k^2 / 2m: the same bulk kinetic scale as eps_F, no new parameter. Two arms, both declared now, nothing else scanned:
* GD (Dirichlet): M = 12 I - Adj_A. Missing neighbours of a surface site count as amplitude zero, so surface sites feel confinement.
* GN (Neumann / free boundary): M = D - Adj_A, D = degree matrix. Constant mode mu_0 = 0.
Each level holds 2 particles (spin pair) per species, as in the continuum ladder. With S(m) = sum_{j<m} s0 mu_j (S linearly interpolated in m),
E(2m) = 2 S(m), E(2m+1) = 2 S(m) + s0 mu_m. Shift = E(N) + E(Z) - 4 S(A/4), subtracted from the LE binding exactly as the continuum ladder shift is
(the continuum case is E(2m) = d m(m-1), reference 2 E_even(A/4)). The reference is A-only, so it cancels in isobaric differences, as before.

Metrics: mean |error| %, weighted sum|dB|/sum B, by class all / light A <= 20 / medium 20 < A < 60 / heavy A >= 60, median signed %, and the ladder's
own asymmetry coefficient a_lad(A) = shift * A / (N - Z)^2 (median over |N - Z| >= 2) in bands 16-40, 41-90, 91-150, 151+ (compare PR 12273 P3: bands rise with A).

Predictions (written before running; each can fail):
* Q-b1. Heavy A >= 60 weighted error stays within 0.5 points of LE's 1.98 % for GD and GN (the bulk limit of the spectrum is the continuum Fermi gas).
* Q-b2. GN lowers the light A <= 20 mean error below LE's 27.3 %, GD does not (zero-point energy cancels in the shift, but level bunching differs).
* Q-b3. The band medians of a_lad rise with A for GD or GN (surface-compressed bandwidth at small A); the continuum ladder's a_lad is flat by construction.
Pass for "this replaces the continuum ladder": light A <= 20 mean < 20 % AND weighted all <= 2.30 % AND mean all <= 4.00 %, for the same arm. Else fail, and say which.

## Test (c): shell ablation for A > 20 on the best arm
Arms on the cached rows: LE (production shell), LE_noshell_gt20 (shell set to 0 for A > 20, kept for A <= 20), LE_noshell_all, and the same three
on E (share only) and P (production) for context (P/E rows are the PR 12236 experiment; they are NOT new, only the LE rows are).
Near-magic set: Z or N within 2 of {2, 8, 20, 28, 50, 82, 126}; its count is compared with PR 12236's 974 and any mismatch is reported (not hidden).
Prediction Q-c1. On LE the ablation changes the mean error by under 0.3 points in either direction (LE is nearly unbiased, so the shell, which is
mean-negative, now removes over-binding); Q-c2. near-magic mean error is worse without the shell (it carries the closure signal). Pass for "ablation
helps": mean AND weighted error on A > 20 both fall. Report whichever happens.

Checks the report must carry: nonexact-compute-audit --check on the merged tree, no float64 literals, files added by explicit path.
