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

## Stale labels found (not changed here)

* The scorecard text and `canonical_mass.py` say the constituent m_n is `-486 ppm`; the committed witness gives +176.7 ppm (m_n,pred 939.73143 vs 939.56542).
* ACCURACY.md row 1 shows 0.062 % mean mass error, the prose near line 472 says ~0.049 %.
Both need an owner-side reconciliation; the first may be the scored D1 = A value versus another pin.

## Is there a braid/Hecke relation linking the two?

Read from `tetrahedral_3d_simplicial_binding.py` and `canonical_mass.py`: binding uses
`b_pair = m_e (1+q)/hbar^3 * b1_k2_markov` with the like/unlike ratio `w_like_over_pn` (Markov trace on the K2 slot);
the neutron mass uses `m_p + m_e + Q_beta`-type scored D1 = A (`|eps_flavour(V^3)| E0`). The only shared
inputs are q0 and m_e; no shared trace coefficient or edge share enters both. The one candidate link is the
open n-p unit: it sets d_n (mass) and the unlike-vs-like pair weight (asymmetry term of binding). That is a
hypothesis; it would need a Lean class stating one n-p unit controls both, and no instance exists.
Nothing is claimed as derived.

## Options (default: nothing changes)

1. Record the propagation factor and neutron floor in ACCURACY.md next to the mass row (recommended: it stops binding progress being judged on this row).
2. Score the mass row on the binding-only residual N d_n removed, as a second column.
3. Do nothing.
