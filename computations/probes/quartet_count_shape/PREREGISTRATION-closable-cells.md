# Closable quartet cells per (Z, N) from the vacuum-ring rule (preregistration)

Date 2026-12-18. Owner tap 16:15Z, "Yes: count closable cells per (Z,N)". Committed before any count or score is computed.

## Rule (derived parts and fixed conventions)
- Labels. Production's sites are the four FCC cosets (x mod 2, y mod 2, z mod 2) ∈ {000, 110, 101, 011}; protons go
  on 000 and 110 (p_pref), neutrons on 101 and 011, with min(Z, N) protons (production's mirror rule). Isospin is the
  production label. Spin is fixed by the convention s = x mod 2 for every site (so 000 → p↑, 110 → p↓, 101 → n↓,
  011 → n↑; an overflow neutron on 000 is n↑, on 110 n↓). Sensitivity arm: s = y mod 2. Neither is chosen by score.
- Closure (QuartetSingletClosure, proved): a tetrahedral cell reaches the vacuum ring only if its four labels are
  distinct. A repeated label gives a zero antisymmetric state (Pauli).
- One loop per strand (rule of this test): each nucleon's strands close into at most one loop, so closed quartets are
  vertex-disjoint. n_cl(Z, N) = the maximum number of vertex-disjoint tetrahedra of production's complex with four
  distinct labels (exact, integer program).
- Binding: QL-L2 (RESULTS-loop-half.md) with n_q replaced by n_cl: B = base + n_cl·Δ·(4 + 2w)·b.

## Predictions (before the run)
1. n_cl ≤ n_q for every nuclide (each closed quartet uses one label of each kind).
2. Mean |error| over A ≤ 20 is lower than QL-L2's 13.99 %.
3. For A ≤ 20 with |N − Z| ≥ 5 the signed median stays above +10 %: the rule removes cells, not neutron-excess bonds.
4. Over all 2542, mean |error| is within 1 point of QL-L2's 2.01 %.

## Interpretation (fixed now)
- If 1, 2 and 4 hold, the closable-cell count is a derived surface correction to n_q, and the quartet cell term
  follows from the vacuum-ring rule plus one-loop-per-strand.
- 3 tests the expectation that neutron-excess overbinding is a separate (bond) problem.
