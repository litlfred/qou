# Spreading the merged compute speedups (S-D), 2026-12-11

Sibling S-D of the merged-PR review (1,293 PRs merged Dec 5–11). Brief: take
the compute wins C1–C7 of that review to every producer that can use them,
benchmark first, and keep every output exact and unchanged unless a change is
derived. Measured on a 4-core cloud container, main at `08df7223c`.

## Summary

| # | Win | Outcome |
|---|---|---|
| C1 | Batched Geck–Pfeiffer χ (#12734) | Already spread by #12734 itself. Nothing left that pays. |
| C2 | Euler–Habiro Li₂^q (#13270) | 23 local q-dilog copies outside `_li_2_q_util.py`; none is on a hot path. 12 of them stop the series early (a precision lead, not a speed one). |
| C3 | Certified cuts (#12661, #12689) | Still blocked where #12689 left it: three scored files wait on their trace engines. |
| C4 | Schur elimination in qou-mesh (#12009) | No Python probe is bound by a Laplacian solve, and qou-mesh has no Python binding. Nothing to spread. |
| C5 | Folded-walk jet (#13271), bar-involution folding (#13273) | #13273 reproduces. #13271's headline ratios compare a truncated jet with the full trace. |
| C6 | Closed-form angles (#13420) | The four scipy angle producers of bean qou-7k0l now use the closed forms: PR #13475. |
| C7 | Nat-encoded monomials for the U4 kernel check (#11715) | Owned by the rational-associator thread (bean qou-rat8, PR #13433). Not touched here. |

## C1 batched χ

`grep chi_q_via_gp` finds 27 files. After #12734:

- `derived_chi_catalogue_parallel.parallel_chi_q_via_gp_batch` defaults to the
  batched Rust call, so the sweep and every caller of it already batch.
- The remaining per-shape calls are the ones #12734 left on purpose (its P3
  table): sub-millisecond n ≤ 6 harnesses (`..._bridge_factor_deuteron`), the
  matrix-M benchmarks that time Rust per shape, a single-λ cross-check
  (`..._lr_scaffold`), and docstrings.

## C2 q-dilogarithm copies

The two slowest producers with a local copy were profiled:

| producer | wall | where the time goes |
|---|---:|---|
| `sweeps/paper_six_term_isotope_sweep.py` | 46 s | 81 % in `term5_v2_chirality._chi_of_word_structured_mp` (mpf matrix χ of general words `cσ + dI`); its Li₂^q already delegates to `li_2_q` |
| `canonical_plus_multibrane.py` | 114 s | 96 % in `sympy.simplify` inside `markov_trace_canonical.tr_M_element` |

Every other copy runs in under 1.5 s. Microbenchmark of
`derived_masses.li2q_symmetric` against `li_2_q` (same function, both at the
working precision):

| z | 50 dps | 100 dps |
|---|---:|---:|
| −0.0098 | 2× | 2× |
| −0.9 | 19× | 36× |
| −0.989 (per-atom volume) | 156× | 303× |
| −0.999 | 946× | 3481× |

Values agree to the last 1–2 digits, so a switch can move the last printed
digit: it is a witness change and needs a card. Copies that stop early (the
precision lead): `canonical_lepton_braid_words` (|t| < 1e-55, ≤ 300 terms),
`per_generator_V_hat_general` (1e-55, ≤ 500), `xi_ell_phi_q_probe` (1e-55,
≤ 600), `t6_lepton_h3_3channel_convention` and `t6_three_halves_factor_probes`
(1e-50, ≤ 500), `f_ell_derivation_via_per_braid_mass_tower` (1e-55, ≤ 200),
`qbeta/qbeta_scaling_bridge_investigation` (fixed 400 terms),
`probes/pentagon_to_borromean_h4_probe` (fixed 80),
`probes/pentagon_multipair_borromean_h4_probe` (fixed 60),
`deltalambda/borromean_3body_cluster_sign_probe` (1e-45, < 400),
`canonical_plus_multibrane._li2q_sym` (float64). `derived_masses.li2q_symmetric`
and `probes/mtower/f3b_slot_sum_variants_probe.li2q_series` sum to the working
precision and are accurate. `closed_form_cuts.li2q_pochhammer` is an Arb-ball
evaluator and should stay as it is.

Two speed leads that are not C2: the six-term sweep's χ kernel (general
letters, so the sign-only batched GP does not apply; the nucleon block
splitter or the fixed-point engine of #11652/#11673 might) and the sympy
`simplify` in `tr_M_element` (its own docstring says the numerics do not need
it; `simplify=False` would change the evaluation tree, so a card is needed).

## C3 certified cuts

`certified_cut` is used by `canonical_mass.py`, `pauli_ladder_conditional.py`
and three `odd_odd_nz_wire` probes. `binding_canonical.py`,
`deuteron_from_scratch_ledger.py` and `mass_table_comprehensive.py` keep their
working precision because, as #12689 found, `chi_all_lambda_any`, the nucleon
τ_M and the Li₂^q tower return `mpf` even for an exact q. Bean qou-sdx10 is
open (todo). The Li₂^q piece already has an interval evaluator
(`closed_form_cuts.li2q_pochhammer`); the χ transfer and τ_M are the real work.

## C4 Schur elimination

The Coulomb and Kron probes (`probes/coulomb_error_attack/*`,
`massive_laplacian_coulomb_cell`, `fcc_cluster_energy_exact_probe`,
`electrical_collision_network_probe`, `mtower/f8_*`, `mtower/f10b_*`) solve
small systems. The slowest, `electrical_collision_network_probe` (10.6 s),
spends its time in `mp_trace_prod`, not in a solve. #12009's own gain is
721 → 589 ms for the full Green function; the large win (13.5 ms) is only for
the tree weight, which none of these computes.

## C5 independent benchmark

Re-run on this container:

| claim | PR text | here |
|---|---|---|
| dense 85-dps Cholesky, 2× folding | 5.72× → 6.76× | 6.53× |
| bar-symmetric LP/SDP IPM | 5.65× | 5.42× |
| 229-mass-number H₃(q₀) sweep | 535.65× (47.27 ms) | 456.8× (52.73 ms) |
| max discrepancy | 5.44e-82 | 5.44e-82 |
| folded-walk jet, A = 4 | 1,808× (N = 2) | 1,350× (N = 2; 2.14 s → 1.58 ms) |

The #13273 numbers hold. The folding is exact for Q-invariant matrices, and
its baseline is the same 85-dps IPM unfolded, so it is a fair comparison. It
is wired into `all_nuclides_sdp_admissibility_mp.py` only. The other SDP
producers (`joint_tower_sdp_solver*.py`, `deuteron_real_sdp.py`, the
confinement probe) call cvxpy or Clarabel in float, where the folding would
change the numbers.

The #13271 numbers are real for what they measure, but that is not the full
trace. The jet DP computes tr modulo h^(N+1) for N ≤ 4, and the witness
records `encloses_exact: True` for its interval. At n = 12 the jet value
S₁₂·w₁₂·q₀⁶⁶ = 3.882 is not the full tr_M(T_w0) = 4.277. So the 1,000× is
not a drop-in speedup for any producer that needs the full trace. It helps
only a consumer that needs the low jet, and none was found.

## C6 closed-form angles

PR #13475: `h2o_angle_q2_symmetric_block`,
`molecular_angle_symmetric_block_general`, `molecular_braid_angle_table` and
`molecular_angle_derive_related` use `hydride_angle_deg` and
`trigonal_angle_deg`, added to `molecular_angle_master_table` from its
existing cubics. Stdout is byte-identical and every 5-dp value is unchanged.
Runtime goes from 13 s to 1.5 s. Still on Nelder–Mead, with energies that
differ from the master table's (other kernels n, truncations, active sets):
`h2o_angle_gb_truncation_inverse`, `h2o_angle_activeset_gb`,
`h2o_bond_angle_magnitude_vsepr`, `crystal_lattice_geometry`.

## C7

The U4 kernel check is being driven by the rational-associator thread (Nat
literals, a fine split, PR #13433). Not duplicated here.

## Production mass table regression (asked mid-thread)

On main `08df7223c`, `mass_table_comprehensive.py` took 33.8 min wall and
132 CPU-min (41 s on Dec 5). cProfile and py-spy: 92 % in
`nuclear_shell_term.ShellTerm.delta_b`. Of that, 60 % is a dense
`numpy.linalg.eigvalsh` of a ~200×200 tridiagonal well (17 per call, two calls
per nuclide, 14,972 nuclides) and 27 % is the Kruppa bisection's `_cum`. The
4× gap between CPU time and wall time is OpenBLAS threads spinning on small
solves.

PR #13535 (speed only): it prefetches the shell term in worker processes, runs
an n0-only bisection with the same operations, uses one BLAS thread per
process, and computes the strong parts once. Wall time 33.8 → 6.7 min. The
witness is byte-identical apart from provenance, and stdout is identical
apart from wall/eta.

Tridiagonal solver: tested and not adopted. Under contention,
`scipy.linalg.eigh_tridiagonal(select='i', 0..39)` looked 10–80× faster per
well, but that was the dense solve's BLAS threads spinning. With one BLAS
thread (as #13535 sets), the full mass table takes 407 s with the tridiagonal
solver against 400 s dense, and 30 random wells take 2.23 s against 1.93 s
CPU. The switch moves `delta_b` by up to 6.6e-11 MeV. All 14,972 rendered rows
are unchanged; five 80-digit AME summary statistics move by 2e-17 to 3e-14
(relative). No speed gain, so the bit-identical dense solve stays.
