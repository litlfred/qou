# Preregistration: edge share as an UNKNOWN-MECHANISM exponent column (row binding_edge_share_unknown_mechanism)

Written before any number is computed. Scope (a). mpmath only; AME2020 is the comparison side. Same 2542-nucleus table, cache convention and shell/Coulomb/ladder conventions as `ladder_plus_one_cell_edge_share` (rows_cache.json of binding_error_budget).

## Question (owner, 2026-12-06)
Is the only gap a mechanism? If z_D^sqrt(2) (and x(q) = ln(1/2)/ln z_D) is put in as an unknown mechanism, what does it do to accuracy downstream?

## Arithmetic fact fixed in advance (not a result)
z_D(q0)^sqrt2 = 1/2 (1 + O(3e-4)). So replacing the bulk 1/2 by z_D^sqrt2 changes every bulk edge weight by about 0.03 %. The near-match cannot, by itself, move accuracy; any change is the 0.03 % of the bulk edge term. x(q) = ln(1/2)/ln z_D equals 1/2 at q0 by construction (zero change at q0; it only changes the q-dependence).

## Arms (0 fitted parameters)
- L1: share z_D on edges in <=1 tetrahedron, 1/2 on edges in >=2 (the wired row, control).
- U_sqrt2: z_D on <=1 cell, z_D^sqrt2 on >=2 cells.
- U_x(q): z_D on <=1 cell, z_D^{x(q)} on >=2, x(q) = ln(1/2)/ln z_D (algebraically 1/2 at q0).
- U_all_sqrt2: z_D^1 at <=1 cell with exponent sqrt2 on >=2 (same as U_sqrt2; kept as label check).
- Decoys, same slot: bulk exponent y in {1.3, 1.5, pi/2, 1.2, 1.6}. Exact list: 1.2, 1.3, 1.5, 1.6, pi/2, e/2, phi (golden ratio), 4/3; list fixed: [1.2, 1.3, 4/3, 1.5, pi/2, 1.6, phi, e/2].
- Scan: bulk exponent y on a fine grid 1.0..2.0 (step 0.01); report y* = argmin of the weighted error and the curvature width (y where weighted error rises by 0.05 points).
Metrics: mean |err| %, weighted sum|dB|/sum B, by class all / light A<=20 / medium / heavy A>=60, plus 2H,3H,4He.

## Predictions
P1 U_sqrt2 differs from L1 by < 0.05 points in every class (the 0.03 % fact). P2 y* lies within 0.05 of sqrt2 OR the error surface is flat enough that sqrt2 is not distinguished from the decoys inside 0.1 of y*; either way we report the width, not the point. P3 the decoys with |y - sqrt2| > 0.1 are WORSE than L1 in the weighted metric by more than the sqrt2-vs-L1 difference (the data pins the bulk exponent to the 1/2 value from the classical side already). Selection hazard: the null for "a nice number lands within 0.032 % of 1/2" is the density of nice constants: count of expressions from a fixed small grammar (a^b, a in {z_D, 1/z_D}, b in simple radicals/rationals up to height 4) within 0.1 % of 1/2 vs a random target; report the count and the look-elsewhere-corrected chance.
## Downstream
Re-run the same arm slot where the one-cell edge share enters: (1) 2542-nucleus binding (this probe), (2) mirror/Coulomb is in the Coulomb term, which does not read the edge share in rows_cache (state this, test only if the evaluator exposes it), (3) beta Q composite = difference of binding of parent/daughter: recompute from the table, (4) alpha multiples D(n alpha), (5) ACCURACY.md rows.
## Wiring criterion
Conditional row, labelled "unknown mechanism", never Derived; Lean class with no instance. If P1 holds the row is wired as a labelled near-identity, and the report says the downstream effect is nil by arithmetic.
