# Preregistration: does the muon argument give the slope of the proton law? (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Coordinator's brief: carry the muon argument to `V^3`, leave the `-12` alone.

**The argument (PRs #19809, #19821, taken as given).** (M1) The mass is additive on exact sequences and one more letter multiplies it by `p = 1/q`. The resolution of the vacuum ring A then gives `m(A) = m(R)/(1-p)^2`.
(M2) The undressed mass is a sum over tetrahedra, so it is m_e times the volume of a bundle.

**Target.** The slope `2 F_Bor Vol(4_1)/hbar^2`, `F_Bor = tr_M(V^3) [3]!/q^3`, as an identity in the Laurent series ring Z((p)), where the count of states lives. No number at q0 decides anything.

**What M1 and M2 allow for a word w.** `mass = v(w) G(w)/(1-p)^2`, where v(w) is a bundle volume in units of Vol(4_1) and G(w) is the graded count of copies of A.
A derivation needs one choice of v and one of G, applied to both words, with `v G = 1` for the muon and `v G = 2 F_Bor` for the proton.

| choice of v | muon connector, conjugate to V | proton |
|---|---|---|
| T, punctured-torus bundle of the word | 1 | 3 for V^3 |
| D, three-strand (disc) bundle of the word | 2 | 6 for V^3 |
| T1 or D1, bundle of the repeated letter V | 1 or 2 | 1 or 2 |
| C, torus bundle of the connector X e^-1 | 1 | that of `V^3 e^-1`, to compute |

| choice of G | reason |
|---|---|
| N, one copy | the muon as derived |
| F, `tr_M(w) [3]!/q^3` | the proton law's own count, applied to every word |
| J, closure over the unknot, `[2]^2 tr_M(w)` | the closure of V is the unknot, so this is 1 for the muon |

**Tests.**
1. All 5 x 3 pairs against both targets, exactly.
2. Is `F_Bor` a count of states: are all coefficients in Z((p)) whole, and are they non-negative?
3. The same for the total count `F_Bor/(1-p)^2`.

**Disclosure.** I worked out most of table 1 by hand first: T and D give 3 and 6, no pair should pass, and the pair (T, J) agrees with the target at q = 1 only. The coefficients of tests 2 and 3 beyond the first four are not known to me.
