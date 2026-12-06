# Why a binding fix barely moves the scored mass error (2026-12-06)

Scope (a), diagnostic. Nothing wired, no number changed. Probe:
`computations/probes/binding_to_mass_propagation/propagation_probe.py`, run on the committed
`mass-table-comprehensive` witness, `ame2020.json` and `master-atlas-80dps` (measured this session).

## The scored mass is a constituent sum, not an AME atomic mass

`scripts/generate-accuracy-scorecard.py` scores `m_symbolic_MeV` against
`m_exp = Z m_p,exp + N m_n,exp - B_AME`. The table value obeys
`m_pred = Z m_p,pred + N m_n,pred - B_pred` (residual 1e-6 MeV over 2542 nuclides). Hence exactly

    m_pred - m_exp = N d_n + Z d_p - (B_pred - B_AME),   d_p = -2.7e-9 MeV, d_n = +0.166011 MeV (+176.7 ppm).

Electrons never enter (nuclear rest mass); the atomic-vs-nuclear convention only touches AME's
B_AME at the ~4 ppm level for the heaviest nuclei and is not the cause.

## Propagation, measured (2542 nuclides, A >= 2)

| quantity | value |
|---|---|
| mean binding error \|dB\|/B | 6.107 % |
| mean B/M (the propagation factor) | 0.866 % |
| mean scored mass error | 0.0622 % |
| mass error if binding were exact (only N d_n left) | 0.0103 % |
| mass error if the neutron mass were exact (only binding left) | 0.0525 % |
| nuclides where N d_n and the binding miss add (same sign) | 2430 of 2542 |

So a 1 % relative change in B moves the mass by 0.0087 %. The 23.8 -> 6.1 % binding improvement
is worth about 0.15 % of mass, and the next 6.1 -> 3.25 % (PR 12412, bridge share, Reading, not
re-run here) is worth about 0.024 %, so the mass mean would go from 0.062 % to roughly 0.038 %
(upper estimate: binding part 0.0525 x 3.25/6.11 = 0.028 plus the 0.0103 floor, which add in
96 % of cases). Not recomputed per nuclide; the probe of PR 12412 does not store B per nuclide.

Why it looks flat: (1) the metric is already 99.94 % and binding is under 1 % of M, so large
binding gains shrink to hundredths of a percent; (2) a floor of 0.0103 % (176.7 ppm x N/A) is the
neutron mass, independent of binding; (3) the sigma-pull columns do not move: sigma_m comes from
keV-level B_AME and the nucleon masses, so "within 1 sigma" needs binding to keV, and stays 1/2542.

## Stale labels, reconciled with evidence (changed in ACCURACY.md through the generator)

* **`-486 ppm` constituent m_n** was the value before the 2026-12-05 per-state Q_β normalisation.
  `computations/m_p_substrate_identity_50dps.py` (header, lines 11-13 and 351-356) now states +177 ppm
  ("+21.2 % on Q_β"), and `master-atlas-80dps` carries rel_ppb 176 688.7. The scorecard cell and the
  template sentence ("-0.4569 MeV shortfall") now read the witness. `canonical_mass.py` docstrings
  (lines 25, 85) still say -486 ppm; they are code comments in a Python file and are left for the owning thread.
* **0.049 % / 0.047 %** was hard-coded prose in the template; the table in the same file reads 0.062 % / 0.058 %. The prose now takes the generated numbers.
* The accuracy-gap audit rows (Q_β 5.5e8 ppb, m_n 4.6e5 ppb) come from `per-observable-100x-status` on the
  binding-scored element, a different row from the free-neutron facade; three Q_β values coexist. They are not merged here.

## m_n offset versus the Q_β row

`m_n - m_p - m_e = Q_β` and m_p is pinned (d_p = -2.7e-9 MeV), so d_n = +0.166011 MeV is the Q_β offset itself:
0.166011 / 0.782333 = +21.2 %, the figure the producer states. So the neutron floor in the mass row is not an independent defect: it is the free-neutron Q_β error
(`qou-1j51`, `2026-12-05-np-current-loop-is-a-unit-change.md`: per-state cell 0.948 MeV against a strong target 1.66 to 1.87 MeV by literature). Closing the n–p unit closes the floor.

## Can the n–p unit become a Lean conjecture class?

Not written, and I recommend waiting for your word: it would be a new conjecture. A content-bearing class needs a
stated functional relation, and the corpus has none. The two sides are separate objects: d_n comes from |ε_flavour(V³)|·E₀ (weak/flavour cell), the like/unlike ratio `w_like_over_pn` from the K2 slot-1 Markov
invariant in `tetrahedral_3d_simplicial_binding.py`. A candidate statement would be: *one unit U controls both the neutron-minus-proton cell and the like/unlike pair-weight ratio*. Without a derived coefficient
that class would be empty or fitted, which the rules forbid. The testable precursor: compare the asymmetry-term shortfall (PR 12392) with the Q_β shortfall under the same unit factor.

## Literature

Nuclear mass = Z m_p + N m_n - B is the textbook definition (Bethe–Weizsäcker mass formula). AME2020 (Huang et al. 2021, Chin. Phys. C 45 030002, held in `library/huang-2021-chinese-phys-c-45-030002`)
defines atomic mass with the electron binding energy B_e; AME binding energies therefore carry B_e (about 14.4 Z^2.39 eV), at most ~4 ppm of M for Pb, below the neutron floor (177 ppm) by 40x.

## Options (default: nothing changes)

1. Record the propagation factor and neutron floor in ACCURACY.md next to the mass row (recommended: it stops binding progress being judged on this row).
2. Score the mass row on the binding-only residual N d_n removed, as a second column.
3. Do nothing.
