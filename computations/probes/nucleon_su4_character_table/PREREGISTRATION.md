# Nucleon-level spin-isospin (Wigner SU(4)) character table: preregistration (2026-12-05, before any number)

Literature (comparison, not import): Wigner, Phys. Rev. 51 (1937) 106 (supermultiplet; SU(4) of spin-isospin); Franzini and
Radicati, Phys. Lett. 6 (1963) 322 (SU(4) breaking by spin-orbit in heavy nuclei); Racah, Phys. Rev. 63 (1943) 367 (seniority
and Casimir operators); Talmi, Simple Models of Complex Nuclei (1993) (SU(4) and the symmetry energy). Casimir of U(4) shape l:
C = sum_i l_i (l_i + 5 - 2i) - A^2/4 (standard; no measured input).

Object. For A nucleons, the spin-isospin shape (l1..l4), sum = A, lowest (most symmetric) for given spin S and isospin T:
rows a+u, a+v, a-v, a-u with a = A/4, u = (S+T)/2, v = (T-S)/2 (T >= S; swap roles otherwise).

Closed form to be checked symbolically: C = S^2 + T^2 + 2S + 4T for T >= S (so S = 0 gives T^2 + 4T), against the isospin-only
SU(2)_T Casimir T(T+1).

Question. The asymmetry gap (campaign rank 2) has "about half of a_A missing". Does adding the spin character
(SU(4) instead of isospin-only) supply a roughly uniform factor of 2 over the nuclide chart?

Predictions, fixed now.
P1. C(S=0, T) = T^2 + 4T exactly, and C/(T(T+1)) = 1 + 3/(T+1) for S = 0.
P2. Over AME2020 nuclides with T >= 1 (S = 0 for even A, 1/2 for odd A), the median of C/(T(T+1)) is below 1.6, and for
    A >= 60 below 1.25. So spin does not give a uniform factor 2.
P3. The T-dependence (T^2 term) is the same in both; the extra weight is linear in T, so it mimics a surface-like or constant
    shift, not the volume-like asymmetry coefficient.
Decision rule. If P2 fails (median >= 1.6 at A >= 60) the SU(4) reading is a live carrier for the missing half and goes to the
binding thread as a Conditional candidate. Otherwise: not supported (scope a). No binding number is read; AME enters only
through (Z, N). Caveat recorded in advance: SU(4) is broken by spin-orbit in heavy nuclei (Franzini-Radicati), so large-A
rows are an upper bound on the SU(4) content.
