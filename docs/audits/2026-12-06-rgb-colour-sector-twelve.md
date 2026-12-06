# RGB colour-sector test of the 12 in m_p = 2(m_mu F_Bor - 6 m_e)

**Date:** 2026-12-06 · Issue 12471 · Scope (a): probe only, nothing wired, nothing Derived, no Conditional row. Lead from the owner via the U(1) thread. Probe: `computations/probes/rgb_twelve_test/`.

## Literature first
Weight diagram of the 3 of SU(3) as the projection of the coordinate axes perpendicular to (1,1,1), and the Weyl group of sl3 as S3 permuting them, are textbook (Humphreys, Lie algebras; Fulton-Harris sec. 12-13). Quantum dimension [n]_q > n for real q > 1 is textbook (Kassel). Nothing new is claimed. Not re-read this session: any source giving a q-deformed correction to an integer count in a mass formula.

## Target (defined before any test is run)
X(q) := (2 m_mu(q) F_Bor(q) - m_p) / m_e, with m_mu(q)/m_e = Vol(4_1)/hbar_q^2 (the muon formula), F_Bor as in `computations/m_p_substrate_identity_50dps.py`, m_p/m_e the CODATA 2022 ratio. At the proton pin X = 12 by construction (round trip). The value to explain is X at the muon pin q_mu = 1/(1 - sqrt(Vol(4_1)/R)), R = CODATA 2022 m_mu/m_e. The owner states X(q_mu) = 11.99955224 (deficit 4.4776e-4, 3.73e-5 relative to 12); the probe recomputes it. Tolerance sigma_X: propagate sigma_R (4.6e-6 on R) through q_mu and X, and sigma(m_p/m_e); a candidate "agrees" if |X_cand - X(q_mu)| <= 2 sigma_X. Candidate is evaluated at q_mu.

## Preregistered tests (list fixed now; nothing added after the run)
Geometry (exact, Fractions): G1 the three vectors v_i = e_i - (1/3)(1,1,1) have equal norm, pairwise dot -1/2 of the norm squared (120 degrees) and sum 0. G2 S3 permuting axes acts on {v_i} as the full permutation group (orbit of size 3, stabiliser Z2); on the 6 roots v_i - v_j as a free regular orbit; on the weights of 3 (x) 3bar as 6 roots + weight 0 with multiplicity 3 (9 = 8 + 1: adjoint has zero weight multiplicity 2). G3 12 = 2 x |S3| = 4 x |Z3| = |A4| = |V4| x 3 as group orders (V4 the Klein four group, A4 = V4 x| Z3, index 5 in A5).

Integer colour-sector counts (classical; each is a count, not a derivation): N1 3 colours x 4; N2 dim V_(2,1) x |W(sl3)| = 2 x 6 (the plane perpendicular to (1,1,1) IS the 2-dim standard rep of S3, so the existing factorisation reads as dim(weight plane) x |Weyl group|); N3 nonzero weights of 3 + 3bar + adjoint = 3+3+6; N4 dim(3 (x) 3bar) + dim 3 = 9+3; N5 dim adjoint + 3 + 1 = 8+3+1; N6 dim adjoint + 4 = 8+4; N7 |roots| x 2 = 12.

q-deformed counterparts, evaluated at q_mu with balanced [n]_q = (q^n - q^-n)/(q - q^-1): Q1 4[3]; Q2 3[4]; Q3 2[3]! ; Q4 [3]+[3]+(roots counted as [3]^2-[3]... see below); to keep the list closed Q4 := 2[3] + ([3]^2 - [3]) ; Q5 [3]^2 + [3]; Q6 ([3]^2-1) + [3] + 1 ... closed as Q6 := ([3]^2 - 1) + [3] + 1; Q7 ([3]^2 - 1) + 4; Q8 2 [3]! (as Q3); Q9 inverse-type: 12 * 3/[3]; Q10 12 * [3]/3.

Extensions to other sectors (counts only, no q-test, no hit possible): E1 weak SU(2) doublet components per generation 3x2+2 = 8; E2 gauge bosons 8+3+1 = 12; E3 Weyl group of SU(2) |S2| = 2 and 2 x 3 colours x 2 = 12 for quark chiral doublet components per generation counting both colours-times-isospin-times-chirality; E4 flavour: S3 permuting 3 generations, |S3| = 6.

## Predictions (written before the run)
P1 G1-G3 hold exactly. P2 every N-count equals 12 (they are integers; many routes to 12 exist: the integer 12 has no unique colour-sector reading, so the integer match is NOT evidence for any of them and none can be selected by it). P3 Every Q-form is >= its classical integer for q_mu > 1 (since [n]_q > n), so Q1-Q8 and Q10 have the wrong sign (X_needed < 12) and miss by far more than 2 sigma_X; Q9 has the right sign and size 12(1 - [3]/3 ...) about -0.17, about 400 times too large. Expected null: zero hits. P4 the needed relative deficit 3.73e-5 is not of the size of h^2 = (q - 1/q)^2 (about 0.044), hbar_q^2 (about 0.01) or u (about 0.0085); the test reports the ratios as magnitudes only; no size-matching expression search is made (that would be selection against the target). P5 Look-elsewhere: with 2 sigma_X about 1e-4 in 12 (relative 1e-5) and about 10 q-candidates, a chance hit at random is of order 1e-4 per candidate; a hit would therefore need the further check that it is derived with no tuned integer and keeps the tension closure (m_p at q_mu within 2 sigma of CODATA).

## Hit criterion (fixed)
A hit is flagged only if: the candidate is built from the lists above with no free integer; |X_cand - X(q_mu)| <= 2 sigma_X; and the sign and size are right. Otherwise report a null.
