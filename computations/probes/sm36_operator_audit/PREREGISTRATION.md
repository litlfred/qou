# Preregistration: Euler-operator elasticity test on named exponents (SM-36 row 34 x gaps G13/G8)

Committed before the run. Scope (a). Nothing wired, no scorecard change, no measured value is an input to any identity.

Question. Row 34 is the Euler derivation E = q d/dq on R[q,q^-1]. The elasticity E f / f of a base function is an exponent-like quantity. Do any of the named underived exponents equal the elasticity of a natural base function at q0?

Targets (fixed now): X1 = x(q0) = ln(1/2)/ln z_D(q0) = 1.414877 (edge-share exponent, audit 2026-12-06-edge-share-unknown-mechanism-column); X2 = 2 (one-sided vertex exponent, PR 12419).
Candidate base functions (fixed now, 12): z_D, 1+o, 1-o, 1/(1+o), h=q-1/q, hbar=1-1/q, [2]=q+1/q, [3]=q^2+1+q^-2, q(q-1), 1-hbar^2, (1+o)/(1-o), q^2+1.
Hit rule: |elasticity - target|/target < 1e-3. q0 = proton pin, 1.1099785827513808 (50 digits from computations/qbeta).
Null: elasticities of 12 functions land in a band of width about 2; with tolerance 2e-3 relative on a target near 1.4-2 the chance of one given function hitting a given target is about 0.0015; expected hits over 12 functions x 2 targets about 0.04. Two or more hits would be needed to call it a lead; one hit is numerology (selection hazard: 12 candidates).
Also reported: the q->1 limit of each elasticity (classical limit), because a q0-only hit has no classical meaning (same objection that closed the sqrt2 near-match).
