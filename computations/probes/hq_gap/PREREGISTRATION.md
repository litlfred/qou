# Preregistration: the H_q gap (graded character sum over n) and the Hecke-only series H_sigma (written BEFORE any run)

Date 2026-12-06. Scope (a)/(b) as marked. Exact sympy / Fraction only, no floats, no measured value read, compared or wired.
Status of every outcome: at most Conditional, never Derived. PR 12419, the N-table and the scorecards are not touched.

## Disclosure
The earlier audit `docs/audits/2026-12-06-hq-derivation-attempt.md` already proved several neighbours (N1 H_sigma as a Hecke Molien series, N2 not a function of o). The predictions below that overlap it are restatements; the new content is (i) the Fock / grand-canonical reading and its premises, (ii) the Gibbs per-mode versus Fock-mode fugacity test, (iii) the structural test of H_sigma against the Gibbs vertex-count argument. I derived the predictions by hand before running; they are written as falsifiable. No target value (F_req, AME, CODATA, PDG) is consulted.

## Candidate count (stated before running)
The neutron thread's null set is fixed at N = 12 (9 in neutron_vertex_factor, composed-rapidity, geometric mean, H_q); it already contains (1+o)^-2 and H_q. Nothing here is scanned against any observable, so that set is NOT enlarged by this note. New structural candidates / decoys created here (they would each join a null set if ever scanned):
 C3  H_sigma = 1/(1+h o - o^2)                         [new candidate, Hecke-eigenvalue Molien series]
 D1  multiplicity-weighted Hecke series 1/((1+q o)^3 (1 - o/q))
 D2  uniform/Gibbs product over both modes 1/(1-o^2)
 D3  Fock at the Gibbs-up fugacity t=-o/q: 1/((1+o)(1+o/q^2))
 D4  fermionic Z_F(-o) = 1 - h + o^2 (the inverse of the left twin; used un-inverted as a weight)
 D5  Sym series in q^2: 1/((1+q^2 o)(1+o/q^2))
 Total new = 6 (C3, D1..D5). If all were scanned alongside the neutron set: 12 + 6 = 18 candidates. H_q and (1+o)^-2 are treated as the reference comparators (already in the 12).

## Part 1: why would a vertex weight be a graded character sum over n?
Literature searched first (docs/audits, folio, beans, library sections/ocr): the corpus has the Gibbs reading (`2026-12-06-weak-vertex-factor-on-neutron-q.md`, probe gibbs_vertex_average) and the Hilbert series (fgl/H_PREREGISTRATION.md); no corpus argument for "graded sum over n". External-to-corpus held sources: arxiv-1909.06797 and arxiv-2105.09342 (Plancherel growth as a grand canonical ensemble of Young diagrams, fugacity z); arxiv-2106.07444 (Molien series of the Hecke setting, weights tr_phi as bivariate Molien series); arxiv-0911.4494 (Molien series with the exterior factor).
Predictions:
 P1.1 (Fock) sum_n t^n [n+1] = prod over K-eigenvalues w in {q,1/q} of 1/(1-t w) = Tr_{Sym V}(t^N K); exact to n=20.
 P1.2 (Koszul) fermionic Z_F(t)=1+[2]t+t^2 satisfies Z_F(-t) * Z_B(t) = 1.
 P1.3 (transfer matrix) M=[[ [2],-1],[1,0]] has char poly x^2-[2]x+1 (eigenvalues q,1/q) and the first-row entry of (1-tM)^-1 is sum [n+1] t^n; exact to order 20. So the Pieri/fusion recursion IS the K-transfer matrix.
 P1.4 (Gibbs vs Fock, the key test) the uniform/Gibbs factor per mode is (1/2)/p_+ = 1/(1+o), (1/2)/p_- = 1/(1-o). A Fock mode factor 1/(1-t w_i) equals it iff t w_+ = -o, t w_- = +o. PREDICTION: no common t exists unless h = 0 (t_+ - t_- = -h); with t_+ = -o/q the up mode alone matches. Hence the Gibbs vertex-count reading is NOT the Fock reading of H_q at q != 1. Equal first order in lambda, differ from lambda^3.
 P1.5 (convergence) at t=-o the Fock sum converges iff q o < 1 iff q^3-q^2-q-1 < 0 (q>1); sign change between q=1 and q=2.
 P1.6 (exponent) in H_q the exponent 2 counts the modes (dim V), with one vertex; in the Gibbs reading it counts vertices, with the up mode only. Same value at q=1, different structure. PREDICTION: they coincide to O(lambda^2) in ln, differ at lambda^3 (already known) and the premise "modes vs vertices" is therefore an extra premise.
 Extra premises to be listed in the audit (stated, not proved): grand-canonical (variable quantum number) vertex; bosonic Sym; K-weights not sigma-eigenvalues; fugacity t=-o (sign and coordinate); modes-not-vertices exponent; convergence.

## Part 2: H_sigma = 1/(1-h t-t^2) at t=-o, i.e. 1/(1+h o-o^2), against Gibbs vertex-count, H_q, (1+o)^-2
 S2.1 value at o=0: 1 for all three. (expected PASS)
 S2.2 bar parity: H_sigma(t=-o) is bar-EVEN pointwise (h o and o^2 both invariant under q->1/q). H_q and (1+o)^-2 are not bar-even (their bar images are the left twins). PREDICTION: PASS as a symmetry, but it cannot encode handedness (left twin = right), which the one-sided weak vertex requires. (expected: fails to fit the one-sided premise)
 S2.3 not a function of o: o(-q)=o(q) but h o -> -h o. PREDICTION: H_sigma(-q) != H_sigma(q), so not a function of o.
 S2.4 first-order tie: H_sigma - 1 = h^2([2]-1)/[2]^2 vanishes to order 2 at q=1, so the lambda-coefficient of ln H_sigma is 0, against -2 for H_q and (1+o)^-2 (the vertex-count tie k=2). PREDICTION: FAILS the exponent/vertex-count tie.
 S2.5 formal limit q=1: H_sigma -> 1/(1-t^2) = Molien series of the eigenvalue pair (1,-1) of sigma at q=1, not 1/(1-t)^2. PREDICTION: confirmed.
 S2.6 Gibbs-fugacity compatibility for the sigma-eigenvalue pair (q,-1/q): a common fugacity needs h o = 0, i.e. q^2=1 (mismatch t_+ - t_- = o h). PREDICTION: no common fugacity.
 S2.7 equalities to test (all expected FALSE for generic q): H_sigma = H_q; H_sigma = (1+o)^-2; H_q = 1/(1-o^2); H_q = (1+o)^-2.
 Overall prediction: H_sigma fits the Gibbs vertex-count argument LEAST of the three (fails S2.4, S2.6; S2.2 passes but kills handedness).
Fail rule: any prediction found false is reported as false. Decoys D1..D5 must each differ from H_q and from (1+o)^-2 at q=2 (exact rational check).
