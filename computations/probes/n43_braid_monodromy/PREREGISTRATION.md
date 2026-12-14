# N43: does the braid monodromy (linearised non-abelian Stokes) make the l.s weight the curl factor 1/[2]? (frozen before any run)

Owner, 2026-12-13 19:11Z: "that N43's spin-orbit weight is this curl factor --> check non-abelian Stokes (or
linearization on lie algebra / braid relations)".

Literature: Drinfeld-Kohno (Kassel, *Quantum Groups*, ch. XIX; Turaev, *Quantum invariants*, ch. XI): the
monodromy c_{W,V} c_{V,W} of U_q(sl2) satisfies the balancing axiom c^2 = theta_{V(x)W} (theta_V^-1 (x) theta_W^-1);
its logarithm linearises to 2 t_{12} = C(V(x)W) - C(V) - C(W), and for orbit (x) spin-1/2 this is 2 L.S.
Corpus: non-abelian Stokes is path-ordered holonomy (NonabelianStokesTrace.lean): the holonomy of a small loop
around a crossing pair is the monodromy c^2; a curl is the twist theta.

Test (exact sympy, symbolic s = q^(1/2)): build the U_q(sl2) R-matrix on V_l (x) V_1/2 for l = 1, 2, 3 from
R = q^(H(x)H/2) (1 + (q - q^-1) E (x) F), form M = R21 R12, find its eigenvalues on j = l +- 1/2.
Claims:
- B1. M = q^(4 L.S) exactly on each j sector, i.e. eigenvalues q^(2l) (j = l+1/2) and q^(-2l-2) (j = l-1/2).
- B2. Hence log M / log q = 4 L.S = 2 L.sigma: the l.s weight from the monodromy is an integer multiple of
  log q with no factor 1/[2] (and no q-deformation of the 1/2 in S = sigma/2).
- B3. 1/[2] appears instead as the normalised (Markov) trace over the spin factor: the framed partial trace of a
  curl on V_1/2 divided by dim_q V_1/2.
Verdict rule: if B1-B3 hold, the monodromy route says the l.s operator is exact and classical in its 1/2, and
1/[2] is a trace normalisation, not an l.s weight: the identification "l.s weight = curl factor" is NOT
supported. If B1 fails, report the actual eigenvalues.
