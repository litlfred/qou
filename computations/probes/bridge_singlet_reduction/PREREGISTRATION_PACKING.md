# Preregistration 2: corpus-rule grouping into disjoint alphas, retest of the 3/8 factor (written before any run)

Issue 12284, follow-up to PR 12288. Scope (a), mpmath, `set_compute_dps`, corpus `coulomb_energy_mev`, production shell term, base share 1/2.

## Is there a corpus rule for the grouping?
Searched: the evaluator (`precompute_complex_for_a`, `build_fcc_shell_ordering`), `2026-11-28-ka-b4-pauli-wigner-saturation-synthesis.md` and its Lean file `AlphaQuartetPauliWignerSaturation.lean` (states `m` disjoint (2p,2n) K4 quartets at A = 4m as a counting statement, not a placement rule), `2026-11-28-alpha-cluster-fcc-saturation-audit.md`, `2026-07-13-inter-cluster-bond-term-derive-or-refute.md`. Finding: the corpus fixes the NUMBER of disjoint K4 quartets (A/4) and the structure of one quartet, but gives no rule that assigns FCC sites to quartets. The evaluator fills sites by radial or layer order and every nearest-neighbour pair is an edge; it carries no quartet labelling. So a grouping rule has to be stated here; it is not taken from the corpus.

## Rule adopted (graph-theoretic, uses no energy and no AME value)
G: a maximum set of vertex-disjoint tetrahedra (K4) of the evaluator complex. Where several maximum sets exist, ALL are evaluated and the range is reported (no tie-break by energy). The 3/8 factor of PREREGISTRATION.md applies to every edge with exactly one end in a chosen quartet, or ends in two different chosen quartets; edges inside a quartet or between two unclustered nodes keep 1/2. Applied in complexes with at least one tetrahedron.

## Predictions (written now)
1. 8Be has only two tetrahedra and they share nodes 0 and 1, so the maximum packing has ONE quartet; D(8Be) equals the earlier B3 value, -0.86 MeV (the rule cannot see two alphas there).
2. 12C, 16O, 20Ne: a perfect packing (A/4 quartets) may not exist; expect fewer than A/4 for at least one of them. If perfect, the earlier greedy B3 numbers are one member of the range.
3. The range over tie packings is not zero for at least one nucleus (stated so a null spread is a result).
4. Table (2548): weighted error well above 4.56 % (about 28 %, as B3), because in bulk about 9 of 12 neighbours leave a quartet.
Criteria: as PREREGISTRATION.md (primary: 8Be within 1.5 MeV, 12C, 16O, 20Ne within max(3 MeV, 25 %); secondary: weighted error <= 4.56 %). Supported only if both pass; expected to fail.
