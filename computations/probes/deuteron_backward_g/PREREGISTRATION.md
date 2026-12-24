# Preregistration: the deuteron as a target, solved backwards for the pair scale g (issue 12096)

Written before any number is computed. Calibration-swap, not derivation: the deuteron is used as an input,
so nothing here is a prediction of the deuteron. Scope (a); nothing wired; no Lean.

## Literature first
The (S=1,T=0) minus (S=0,T=1) two-nucleon splitting is the same two-body matrix-element difference that sets the
T=1 minus T=0 gap in two-hole nuclei (Talmi; Cohen-Kurath 1965; arXiv 0710.0310). The singlet np scattering length
a_s = -23.7 fm puts the singlet at a virtual state, 0 to 0.074 MeV above threshold (zero-range 41.47/a_s^2).
Isospin symmetry already ties the 14N 0+ T=1 level (2.3127 MeV) to this splitting, so the N-14 check below is
partly a restatement of known physics; the part that is a test of THIS corpus is whether the corpus weights
w0, w1 (a ratio) and s0 = 1 reproduce it.

## Inputs from the corpus (no fit)
w0, w1, q0, E0 (ruled and order-zero) from `n14_isospin_gap_size/n14-isospin-gap-size.result.json`; the label with the larger weight is
the more bound channel. Units: m_e, m_pi, hbar c, lambda-bar = hbar c/m_pi, d = 3/2 lambda-bar, a = lambda-bar/2.
Comparison data (targets, never corpus inputs): B_d = 2.224566 MeV (AME2020), singlet B_s in [-0.074, 0] MeV,
14N gap 2.3127 MeV, Q_d = 0.2859 e fm^2, r_ch = 2.1421 fm.

## Readings solved
- R1 spin label, no offset: B_L = g w_L. g = B_d / w1.
- R2 spin label, common offset K (zero-point cost): B_L = g w_L - K, singlet at threshold B_s in [-0.074, 0].
  g = (B_d - B_s)/(w1 - w0), K = g w0 - B_s. K is not a corpus quantity; this reading adds one parameter.
- R3 flavour label, no offset: deuteron is the T=0 channel, so B_d = g w0. Sign test only.

## Predictions (stated now)
- P1 R1 predicts a bound singlet, B_s = B_d w0/w1 = 0.436 B_d (about 0.97 MeV), contradicting the unbound singlet.
- P2 R1 predicts an N-14 gap g(w1 - w0) = B_d (1 - w0/w1) = 1.255 MeV against 2.3127 (about -46 %).
- P3 R3 has the wrong sign for the N-14 gap (T=1 more bound than T=0), so the label must be spin (S), which is the
  open #11199 reading; the deuteron picks it.
- P4 R2 gives gap = B_d - B_s in [2.2246, 2.2986], within 4 % of 2.3127 by construction of the physics, not a corpus success.
- P5 Matching: implied g is compared with a fixed trial set, defined now: bases {m_e, m_pi (139.570 MeV)} times
  h0^-k (k = 0..4) times {1/2, 1, 2, 3, 4}: 2 x 5 x 5 = 50 trials; plus the four named units of
  `bond_energy_unit` (m_pi, hbar c/d, hbar c/a, E0_order_zero) = 54 trials counted in total (overlaps counted once each).
  A hit is within 1 % (and, separately, within 0.2 %). The chance a random target in [50, 2000] MeV hits at those
  tolerances is computed exactly (union of windows), so a hit is reported with its look-elsewhere probability.
- P6 Radius, quadrupole: the corpus has no wave function, no tensor operator and no D-state, so Q_d is not testable
  (pure contact S-wave gives Q = 0). Radius: zero-range r_np = 1/(sqrt(2) kappa) against corpus d = 3/2 lambda-bar,
  comparison only.

Trial count for the matching step: 54. Fitted parameters: R1 none beyond g, R2 g and K, R3 g.
