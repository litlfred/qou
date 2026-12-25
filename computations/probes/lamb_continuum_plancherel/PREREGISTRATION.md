# Hydrogen dipole continuum vs a continuous-series Plancherel density (preregistration)

2026-12-14, before any code for this probe. Owner card: "Yes, preregister the Plancherel test".
Context: 93.2 % of the Bethe-log weight is in the continuum (bound shells alone give
ln k0 = -0.21), so k0 is a continuum quantity. Same for a_e (one-loop vertex).

## Literature (from memory, not re-ingested; to be cited before any content use)
- Faddeev's modular double of U_q(sl2), q = exp(i pi b^2): principal series P_s, s > 0, with
  Plancherel density mu_b(s) = 4 sinh(2 pi b s) sinh(2 pi s / b) (Ponsot and Teschner 1999/2001;
  Bytsko and Teschner 2003). Regime: b real (|q| = 1) or |b| = 1.
- Hydrogen continuum: radial Coulomb problem has so(2,1) dynamical symmetry; continuum states
  at fixed l are its principal series. Normalisation at the origin is the Sommerfeld factor
  2 pi eta / (1 - exp(-2 pi eta)) = |Gamma(1 + i eta)|^2 exp(pi eta), eta = 1/k (Bethe and
  Salpeter section 4; Barut and Kleinert 1967).
- The b -> 0 limit of the double sine S_b gives Gamma functions (Kharchev, Lebedev and
  Semenov-Tian-Shansky 2002), so |Gamma(1 + i eta)|^2 is the classical limit of a modular-double
  ratio.

## Hypotheses and predictions (fixed now)
H_A (direct match). df/dE = R(k) mu_b(s(k)) with s affine in 1/k and R algebraic in k.
  Prediction: FAILS for every b in (0, 1] and every s = c/k, c in a grid: the continuum density
  has sinh(pi/k) in the denominator and the factor exp(-(4/k) arctan k), and mu_b has sinh in the
  numerator. Test: the ratio df/dE / mu_b times (1 + k^2)^4 is not constant over k in [0.2, 20]
  (relative spread above 10 %) at every grid point.
H_B (Gamma reading). The Sommerfeld factor equals |Gamma(1 + i/k)|^2 exp(pi/k) exactly, and
  |Gamma(1 + i eta)|^2 = pi eta / sinh(pi eta). Prediction: HOLDS to working precision (a known
  identity; this is a check of the reading, not a discovery).
H_C (QOU regime). The QOU parameter q0 = 1.10997858... is real and greater than 1. The modular
  double needs |q| = 1 (b real) or |b| = 1. Prediction: no b with exp(i pi b^2) = q0 lies in
  either regime (b^2 = -i ln(q0)/pi is purely imaginary, so b is neither real nor of modulus 1
  unless ln q0 = pi). So a modular-double continuum is not reached at q0 without a further
  construction.

## Reading rule
If H_A fails, the modular-double Plancherel density is not the Bethe-log measure, scope (a).
H_B and H_C then say what the continuum object is (so(2,1) principal series with Gamma
weights, classical limit of the modular double) and why QOU's real q0 does not reach it.
Nothing is wired. No fitted b.
