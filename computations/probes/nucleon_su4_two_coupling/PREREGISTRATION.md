# Preregistration: two-coupling SU(4) class and the derivable part of kappa

Written before any number is computed. No fitting; inputs are w0, w1, E0 from
`computations/probes/n14_isospin_gap_size/n14-isospin-gap-size.result.json`.

Reading (not a derivation of the contact P^r treatment): mean-field uniform pair
operator V = w10*Pi(S=1,T=0) + w01*Pi(S=0,T=1) on the SU(4) shape, expanded by
pair-irrep eigenvalues; g = overall pair scale, W = w10+w01, D = w10-w01.

Predictions (exact rational algebra, then evaluated at the stored values):
- P1  32 * sum_pairs V = W*(15n + 3n(n-1) - C4x) + 2*D*(ss - tt), ss=s(s+2), tt=t(t+2)
      (n=2 sanity: 32*w10, 32*w01, 0, 0 on the four pair irreps).
- P2  energy = kappa*C4x + mu*(ss-tt) + affine(n), kappa = gW/32, mu = -gD/16,
      so mu/kappa = -2D/W = -rho = -0.786 (scale free).
- P3  kappa in MeV = E0*s0*W/32 with s0 = 1 (ruled). No parameter is fitted.
- P4  at s=0: E = (kappa-mu) t^2 + (8kappa-2mu) t, linear/quadratic ratio (8+2rho)/(1+rho)
      = 5.36, against 8 for single-kappa SU(4) kappa(t^2+8t). A charge-diagonal pair-class
      energy needs mu = 4 kappa, i.e. rho = -2: excluded by rho = +0.786.
- P5  fixed-shape splitting g*D; with g = E0 it is 0.01899 MeV (matches the N-14 audit,
      which is 122x short of the measured gap because the h^3 scale is not derived).

Open and NOT claimed: which channel (S=1,T=0 or S=0,T=1) is the more attractive one
(the sign of D) is the open spin-reading question (#11199); the absolute scale g;
identification of kappa with the corpus beta decomposition beyond structure.
Nothing is wired to compute; no Conditional row is added unless a compiled class exists
and the scale closes.
