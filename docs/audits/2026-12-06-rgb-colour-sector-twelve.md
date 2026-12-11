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

## Findings (run after the commit of the preregistration, 148c04b57ea)
Probe `rgb_twelve_probe.py`, output `rgb_twelve_probe.out.json`; `scripts/nonexact-compute-audit.py --check` green (0 new, 0 grown); mpmath at 60 dps inside `workdps`, closed forms only (`q_mu = 1/(1 - sqrt(Vol/R))`, F_Bor closed form), CODATA 2022 as labelled inputs.

**Target reproduced.** q_mu = 1.1099785956427390467, q_p = 1.1099785827513808076; X(q_p) = 12 exactly; X(q_mu) = 11.99955223542 (owner 11.99955224), deficit 4.477646e-4, relative 3.73137e-5. sigma_X = 4.716e-5 (almost all from sigma_R = 4.6e-6; m_p/m_e adds 3.2e-8). So the integer 12 misses by 9.49 sigma_X, which is the mu-p tension restated, not a new number.

**P1 geometry holds exactly (Fractions).** The three projected axes have equal norm, pairwise cosine -1/2 (120 degrees) and sum 0. S3 acts on them with one orbit of size 3, on the 6 roots as a regular orbit, and 3 (x) 3bar has weight 0 with multiplicity 3 (adjoint 2, singlet 1; 9 = 8 + 1). 2|S3| = 4|Z3| = |A4| = 12.

**P2 held:** N1 to N7 all equal 12, by seven different routes. Because many routes land on 12, the integer is not evidence for any one of them. One structural observation that is only a reading: the plane perpendicular to (1,1,1) is the 2-dim standard rep of S3, so dim V_(2,1) x |S3| is "dim of the weight plane x |Weyl group of sl3|". That is the same factorisation already in canonical_mass.py, now with a colour name; it does not derive the 12 and does not touch the shortfall.

**P3 held: zero hits.** Quantum-dimension counterparts at q_mu: Q1 4[3] = 12.1748, Q2 3[4] = 12.3290, Q3 2[3]! = 12.2412, Q4 = Q5 = Q6 [3]^2+[3] = 12.3079 (algebraically identical), Q7 12.2641, Q10 = Q1; all above 12 (wrong sign, as [n]_q > n) and 3700 to 7000 sigma_X away. Q9 12*3/[3] = 11.8277 has the right sign but misses by -3644 sigma_X (about 380 times the needed deficit). Note Q1 = Q10 and Q4 = Q5 = Q6 so only 6 independent q-values were tested, not 10.

**P4 held (magnitudes only):** needed relative deficit 3.73e-5; h^2 = 0.0437, hbar_q^2 = 0.00982, pin offset q_p/q_m - 1 = -1.16e-8. The colour-sector deviations from integers (order h^2) are 10^3 times too large. No expression was searched to match the small number.

**Extensions (counts only, no hit possible):** E1 weak doublet components per generation 8; E2 gauge bosons 8+3+1 = 12; E4 generation permutations |S3| = 6. Each can be read as a 12 or a 6, which is the same non-uniqueness as P2.

## Verdict
Null, scope (a). The RGB / Weyl-S3 picture gives a clean geometric reading of why 6 and 2 appear (weight plane of dimension 2, Weyl group of order 6), and the integer 12 has many equal colour-sector counts. It does not explain the q-dependent shortfall: every quantum-dimension deformation of the colour counts moves 12 by order h^2 (about 0.2 to 0.3) in the wrong direction, a factor 400 to 700 more than the needed 4.5e-4. The shortfall is the mu-p tension (11.6 ppb in q) seen through X; a colour count would have to be q-independent, so it cannot cure a q-dependent residual at all. No hit flagged. Not tested: whether a non-quantum-dimension q-dependence (a different Hecke or Markov weight on the colour sector, e.g. the Ocneanu weight y_(2,1)) gives a correction at the 4.5e-4 scale; that would need a corpus derivation of which weight applies and is the natural next lever. Nothing wired, no Conditional row, no Derived.
