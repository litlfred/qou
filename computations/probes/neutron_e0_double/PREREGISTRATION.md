# Preregistration: does E0 already count the transition q⁻²? (pass 13)

Written 2026-12-07 after reading `QOU/Observations/E0BraidClassUnit.lean` and
`computations/qbeta/qbeta_e0.py`, and before any computation for this pass.

## Facts read (no computation)

- Canonical E0 = (m_e/f)/(1−ħ²), with f = q²(q²−1)/(q⁴+1) and ħ = 1 − 1/q (owner ruling 2026-12-04).
- f is the rewrite fraction of the electron's class mass. In the framed two-variable lift
  (framing a, h, z with a²z = z − h), m_e = [2]·a·h (rewrite) + [2]·a/z (free), so
  f = [2]ah / ([2]ah + [2]a/z). Convention D sets a = q⁻².
- The transition weight q⁻² is the K-weight of F (PR #12833, `pivot_conj_lower`), numerically
  equal to the framing a. Pass 12, risk 3: E0's written form has a 1/q².

## Tests

D1. Framing content of the class unit. In the lift, before specialising a = q⁻², predict that
    f = h/(h + 1/z) does not depend on a: the framing cancels between rewrite and free parts.
    Then the 1/q² in the written f comes from h and z, not from a. The class unit carries no
    framing weight.
D2. Handedness of the tower factor. Compute its bar ratio T(q)/T(1/q), with T = 1/(1−ħ²).
    Predict that it is not a pure monomial q^k. A hidden transition weight q^{∓2} would show up
    as a monomial factor q^{∓4} with a bar-even remainder.
D3. Bar ratio of the class unit m_e/f. Predict 1, since f is even (`rewrite_fraction_even`).
D4. Counterfactual: if E0 did contain the transition q⁻², the cell would need q⁻⁴·([2]/2)³
    against the bare E0, or ([2]/2)³ alone against the current one. Predict that ([2]/2)³ alone
    misses (+23 %, known from pass 10), so the data favour "no double count" only together
    with D1–D3. On its own the data cannot settle it.

## Verdict rule

If D1 and D3 hold, the class unit carries no transition weight. If D2 holds, the tower factor
carries no hidden monomial q^{∓2}. Then the q⁻² of the cell is not counted twice.
