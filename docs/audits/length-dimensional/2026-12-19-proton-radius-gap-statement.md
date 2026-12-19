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
