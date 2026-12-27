# Bethe-log continuum from the Verma-module continuation of the q-deformed Coulomb levels (preregistration)

2026-12-14. Written and pushed before any code for this probe exists. Owner card, thread "Write
the Lamb shift paper remark": *"D: Verma-module continuum"* on "Which Lamb shift gap should I
attack next, now that a_e is negative?". Follows `lamb_continuum_plancherel/` and
`lamb_q_continuum/` (PR 14282: neither the modular double nor a real-q q-Gamma weight carries the
hydrogen continuum at q0) and `lamb_ae_vertex/` (branch `claude/lamb-ae-vertex`: the Schwinger
term needs the same missing continuum).

## Literature (first)
- q-deformed hydrogen treats the discrete spectrum only: Kibler and Negadi (quant-ph/0408151,
  E_j = E_0/(4[j][j+1] + 1)); so_q(4) hydrogen (arXiv 1211.6578, eq. 26, E_j = -mu k^2/(8[j][j+1]),
  real q, explicitly restricted to E < 0). No continuum or scattering states in either.
- U_q(su(1,1)) at real q: the continuous spectrum of the q-analogue of the Jacobi (so(2,1)
  principal series) transform, the Askey-Wilson function transform (Koelink and Stokman,
  math/0201272 and references), lives on a compact set in the spectral parameter. Recalled, not
  re-derived here.
- Classical: the hydrogen dipole continuum is the analytic continuation n -> i eta (eta = 1/k) of
  the bound-state formulas (Bethe and Salpeter section 71; Sommerfeld).
No paper found that continues the q-deformed Coulomb levels to positive energy.

## Construction (one choice, stated now)
The U_q(sl2) Casimir on the Verma module of highest weight n - 1 is (q^n + q^-n)/(q - q^-1)^2 up
to an additive constant. Shifting so that n = 1 gives 1, the q-analogue of n^2 is
  N_a(n) = sinh^2(a n) / sinh^2(a),   a = (ln q)/2   (main),
with a = ln q (N = [n]_q^2) reported alongside as the secondary choice, not selected. Bound levels
E_n = -1/(2 N_a(n)) (hartree). The continuum is the Verma continuation n -> i eta:
  N_a(i eta) = -sin^2(a eta)/sinh^2(a),   E(eta) = sinh^2(a) / (2 sin^2(a eta)).
Dipole strengths stay classical as functions of n (bound) and of eta (continuum, strength per unit
eta), so only the energies are deformed; the continuum parameter runs over the fundamental domain
eta in (0, pi/(2a)].

## Predictions
P1 (threshold, exact). The continuum starts at E_th = sinh^2(a)/2 > 0, not at 0: there are no
  states in (0, E_th), and eta is confined to a compact interval, matching the compactness of the
  real-q principal series. In particular the k -> 0 region that made `lamb_q_continuum` diverge
  does not exist.
P2 (finite, right limit). ln k0(q) is finite at every q > 1 tested and tends to
  2.98412855576549761 as q -> 1 (q = 1.01, 1.001, 1.0001, monotone approach).
P3 (size at q0). |ln k0(q0) - 2.98412855576549761| > 0.003 (0.1 %).
P4 (sum rule). The Thomas-Reiche-Kuhn sum with deformed energies differs from 1 by more than
  0.1 % at q0.
P5 (bound spectrum, measured comparison, labelled). At q0 the ratio (E_2 - E_1)/(E_3 - E_1)
  differs from its rational Coulomb value 27/32 by more than 1e-4 relative, far above the 4.4e-6
  agreement of Lyman ratios with rational values (PR 14119). If P5 holds, the Verma continuation
  with a of order ln q0 is excluded at atomic scale, whatever the Bethe log does.

No fitted parameter; q0 from `q_parameter` (Q_MP). mpmath at the precision module's dps. Scope (a):
one deformation family, two values of a. Nothing wired; no paper block changes.
