# Gap statement: proton and neutron radii from the length units (2026-12-19)

Status: scope (a). Nothing wired. Measured radii are comparison only.

## What is resolved
Three CAL lengths up to a pure number: lambda_C (CAL-1), lambda-bar_pi (CAL-3), lambda_C f(q) (CAL-2). A length is unit times a pure number (Lean `length_exponents_unique`).

## What is missing
1. A pure number: r_p / (hbar c / M_p) = 3.998, so about 4. The only candidate is (cusp modulus 2)^2 on the Borromean cell (PR 15793), with no mechanism, plus lambda-bar_pi q^-5 (0.8391 fm), a lattice coincidence.
2. A letter-dependent cusp weight: the neutron sign needs a_d/a_u = 1.0755, about q^0.70. Crossing signs give 0 (u and d share crossings), K = q^(-2 T3) powers give -0.247 or worse (PR 15795 and the letters test).
3. The crossing-to-volume dictionary: V and tetrahedra count are not functions of crossing number; the map must go through cell shapes.

## Excluded (about 500 formulas over 10 PRs)
Pressure powers, gap radii, holonomy powers, mass ratios, facet counts, cusp weights, repulsive partner, Borromean cell invariants. Further formula scans drift into numerology.

## Literature check (from memory; arXiv unreachable here)
Not verified against sources. Skyrme-model nucleon radii are computed from the isoscalar and isovector charge densities, with r_p^2 and r_n^2 set by the isoscalar/isovector split, and the neutron sign comes from the isovector part. Structural analogue: a charge-weighted sum Q_i a_i is the isoscalar/isovector split. Whether the corpus has a letter-dependent a_i is the open question. Needs a source read before any claim.

## Literature check, Skyrme-model nucleon radii (2026-12-19)

Read this session (text fetch, partial pages only):
- Lecture notes on the Skyrme model (arXiv 1604.04850): baryon radii scale as O(N_c^0) while masses scale as O(N_c). The radius chapter (charge radii section) was beyond the readable part, so no radius values were obtained.
- Skyrme-model nucleon notes (arXiv hep-ph/9901240): in that treatment the isoscalar charge radius is an empirical INPUT (0.72 fm, Table III.2 caption), with e = 5.45, f_pi = 64.5 MeV. So at least in that source the isoscalar radius is fitted, not predicted. The isovector value was not in the readable part.

Not obtained: the Adkins-Nappi-Witten (1983) isoscalar and isovector radii. My recollection of about 0.59 fm and 0.92 fm is unverified and must not be used. Source to read: the ANW paper itself, or nucl-th/0502078 (found in search, not opened).

Consequence for the gap: the structural analogue (isoscalar versus isovector split of the radius, which here appears as the needed a_d/a_u = 1.0755) exists in the Skyrme literature, but there the overall scale is a fitted input (f_pi, e). It does not supply a derivation of the pure number about 4. Scope (a): no mechanism found, nothing wired.
