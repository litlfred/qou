# The 1s Lamb shift: what it is, how it is derived, how it meets QOU

Status: diagnostic, Conditional. Literature-first section is from memory of the standard sources (Bethe 1947; Welton 1948; Kroll and Lamb 1949; Eides, Grotch and Shelyuto, Phys. Rep. 342 (2001); Yerokhin and Shabaev 2015; CODATA 2022); not re-ingested, numbers marked (lit) are literature values. Probe and preregistration: `computations/probes/lamb_shift/`.

## 1. What it is
In the Dirac equation with a fixed Coulomb potential, 2s(1/2) and 2p(1/2) have the same energy. Lamb and Retherford (1947) found 2s higher by about 1058 MHz. The cause is that the electron is not alone: it couples to the quantised electromagnetic field. For the 1s level the same effect is larger (about 8.17 GHz in hydrogen) and grows like Z^4 for hydrogen-like ions. Two pieces: (i) self-energy, the electron emits and reabsorbs a photon, roughly 96 percent of the effect at low Z; (ii) vacuum polarisation, the photon of the Coulomb field briefly makes an electron-positron pair, which weakens the pull of the nucleus at short range (opposite sign, small).

## 2. How it is derived
- Welton picture: vacuum fluctuations make the electron position jitter, mean square displacement <dr^2> = (2 alpha / pi) (hbar/mc)^2 L. The potential energy is averaged over the jitter: DeltaE = (1/6) <dr^2> <laplacian V>. For the Coulomb potential <laplacian V> = 4 pi Z alpha hbar c |psi(0)|^2, and for 1s |psi(0)|^2 = (Z alpha mc/hbar)^3 / pi. That gives
  DeltaE = (4 alpha (Z alpha)^4 / (3 pi n^3)) m c^2 L.
  L is a logarithm of an energy ratio: upper cutoff m c^2 (above that the non-relativistic picture fails), lower cutoff the atomic energy scale (Z alpha)^2 m c^2.
- Bethe 1947: do it properly in second-order perturbation theory with photon energy k. The lower cutoff is replaced by the Bethe logarithm ln k0, an average of ln|E_m - E_n| over all hydrogen excited states weighted by dipole matrix elements: ln k0(1s) = 2.984, ln k0(2s) = 2.812 (lit). Result for S states:
  DeltaE = (4 alpha (Z alpha)^4 / (3 pi n^3)) m c^2 [ ln(1/(Z alpha)^2) - ln k0 + 19/30 ],
  where 19/30 = 5/6 (self-energy constant) - 1/5 (vacuum polarisation, Uehling).
- Higher orders (Eides et al.; Yerokhin and Shabaev for high Z): terms alpha (Z alpha)^5, alpha (Z alpha)^6 ln^2, two-loop alpha^2 (Z alpha)^4, nuclear size and recoil.

Which vertices and scales: the electron-photon vertex (e gamma^mu) twice in the self-energy loop with one electron propagator in the Coulomb field; the photon propagator; for vacuum polarisation the closed electron loop inserted in the photon line (two more vertices). Scales: m_e c^2 (upper), (Z alpha)^2 m_e c^2 (atomic), Z alpha m_e c (momentum), alpha (loop counting), ln k0 (Bethe log), the ultraviolet cutoff removed by mass renormalisation (the only place infinities are subtracted).

## 3. Scores (probe, mpmath, alpha = 1/137.035999177)
Targets: hydrogen thread, H 1S-2S excess of Dirac with reduced mass over CODATA 2022 = 7.1e9 Hz; C VI Dirac above NIST theory by 196 cm^-1 (n-independent, so 1s only).
| arm | H 1S-2S | ratio | C VI 1s (cm^-1) | ratio |
|---|---|---|---|---|
| W0 Welton, L = ln 1/(Z a)^2 | 9.344e9 Hz | 1.32 | 293.5 | 1.50 |
| W1 Welton, L + ln 2 | 1.000e10 Hz | 1.41 | 326.0 | 1.66 |
| B Bethe leading formula | 7.088e9 Hz | 0.998 | 183.2 | 0.935 |
O VIII 1s leading formula: 493.8 cm^-1 (W0 842, W1 945); no committed target compared here.
Prediction check (preregistered): Welton arms miss by tens of percent as predicted. The Bethe arm met the 1 percent hydrogen prediction and missed the 5 percent C VI prediction (6.5 percent low), as expected from the missing alpha(Z alpha)^5 and (Z alpha)^6 terms, which are large at Z = 6. The Z^4 estimate 826 vs 1296 in the thread is consistent with a log that falls with Z.
Reading: the Welton picture gets the Z^4 structure and the size within a factor 1.5, but its cutoff is a free choice. The Bethe log is what fixes it, and it needs the full hydrogen spectrum. Using ln k0 from the literature is an input, not a derivation.

## 4. QOU map
Exists in the corpus: vacuum polarisation as a qualitative statement (`observations/vacuum-polarization-virtual-pairs.md`: virtual pair at the exceptional divisor, Skein resolution (q - q^-1) L0 as an R-II move, corrects the crossing energy); a photon-electron trace in Lean (`QOU/StandardModel/PhotonElectronTrace.lean`, name only checked here); alpha derivation (`AlphaEmForm...`), E0 energy unit, one-sided weak vertex factor (1+o)^-2, Coulomb edge weight; a Foldy-Darwin zitterbewegung factor 1 - lambdabar_p^2/(8 r_p^2) in the Cottingham block (proton, not electron). Muonic-hydrogen Lamb shift appears only as proton-radius data.
Not in the corpus (grep of folio, docs, beans): any electron self-energy, a Bethe logarithm, a loop with a cutoff, or an electron-photon vertex with a loop; the electron-mass-origin audit states "no self-energy origin of m_e". So the leading logarithm (the (Z alpha)^4 ln(Z alpha)^-2 term) has no QOU counterpart yet.

## 5. Candidate (not a result)
The natural QOU object for the log is a closed Skein/Hecke loop on the electron strand with a q-deformed cutoff, where ln(1/(Z alpha)^2) would be a ratio of two energy scales m_e and (Z alpha)^2 m_e set by E0 and the Coulomb edge weight. That is a conjecture; no Lean class exists, so nothing is wired. First falsifiable step: whether the corpus Coulomb edge weight reproduces |psi(0)|^2 (Z alpha)^3 scaling, which the Welton prefactor needs.

## 6. Higher orders (preregistered in `PREREGISTRATION-higher-order.md`, probe `lamb_higher.py`)
LITERATURE INPUTS, not QOU: A50 = 4pi(139/128 - ln2/2) + 5pi/48; A62 = -1; A61 = 28/3 ln2 - 21/20; A60 = -30.924 (recalled from Eides et al. and Jentschura-Pachucki, not re-ingested; the Z-dependent remainder G_SE(Z alpha) is omitted). C VI 1s vs 196 cm^-1: order (Z alpha)^4: 183.2 (0.935); with A50: 198.1 (1.011); with (Z alpha)^6: 195.6 (0.998). O VIII: 493.8, 556.3, 544.0 cm^-1. H unchanged. Prediction (within 3 percent) held. The 0.2 percent at order 6 is partly luck, since G_SE at Z=6 differs from A60 and the 196 is itself rounded.
Negative result on "derive from QOU": no QOU object yields the self-energy log, ln k0, A50 or A60. The skein-loop candidate of section 5 is untested: it needs (a) a loop weight with a scale ratio, (b) the Coulomb edge weight giving |psi(0)|^2 ~ (Z alpha)^3. Neither exists in the corpus as a statement, so nothing is wired and no Conditional class is proposed.

## 7. QOU derivation attempts (preregistered, `PREREGISTRATION-qou-derivation.md`; analysis, Conditional)
A. Contact density: PARTIAL, scaling only. The corpus balance (kinetic degree -2, Coulomb degree -1 from the d = 3 lattice Green function, `rydberg-scale-balance`) means H_Z(r) = Z^2 H_1(Z r) up to scale, so any normalised ground state obeys psi_Z(r) = Z^(3/2) psi_1(Z r) and |psi(0)|^2 ~ Z^3 (times (m alpha)^3). That gives the (Z alpha)^3 power. It does not give the constant 1/pi, which is the shape of the ground state (Fock/hydrogen exponential, an input per that block). Not tested on the fcc lattice itself (contact density of the lattice ground state in the continuum limit), which is the real check.
B. Loop weight with a scale ratio: NEGATIVE. A closed skein loop evaluates to a Laurent polynomial in q, which contains no logarithm of a scale ratio. A log can only arise as N ln q with N a count of tower levels between the scales m_e and (Z alpha)^2 m_e. For C VI ln(1/(Z alpha)^2) = 6.26 and ln q0 = 0.104 give N about 60, not an integer by any corpus statement. Idea stays untested; no Lean class.
C. Uehling 4/15 as an RII loop: NEGATIVE. The corpus RII term is (q - q^-1) L0 per loop: linear in h, no integral over the loop momentum fraction and no 1/m^2 suppression. The QED coefficient comes from 2 * integral of x^2 (1-x)^2 dx = 2/30 = 1/15 (times 4 in the level shift). The pattern 1/30 = B(3,3) = 1/(5 binom(4,2)) invites a q-analogue 1/([5]_q binom(4,2)_q), but choosing that to match 4/15 would be numerology, so it is not proposed.
Summary: only the Z^3 power of the contact density follows from the corpus balance; the log, the Bethe logarithm and the Uehling coefficient do not. Missing objects: a continuum-limit statement for the lattice ground state, and a loop with a momentum integral.

## 8. Tower-count log test (preregistered `PREREGISTRATION-tower-log.md`, `tower_log.py`)
Hypothesis: ln(1/(Z alpha)^2) = N ln q0 (or N 2 ln q0), N an integer, one fixed spacing, Z = 1, 6, 8. Result: N = 94.31, 59.97, 54.45 (ln q0 spacing); 47.16, 29.98, 27.23 (2 ln q0). FAIL as preregistered. Z = 6 sits within 0.04 of 60 and 29.98 of 30; that is a coincidence of one point (Z = 1 and 8 are not near integers) and is not evidence. The Z dependence of the log is ln Z, and ln Z / ln q0 = 17.17, 19.93 is not integer.
So the owner's conjecture, in the form "log = integer count of q-tower levels between m_e and (Z alpha)^2 m_e", is refuted in scope (a): this construction alone does not give the log. It does not exclude a loop whose cutoff is set by the Coulomb scale some other way (e.g. a continuous tower depth set by the Green-function degree balance of section 7A). No Lean class; nothing wired.

## 9. Cutoff, strand-level sum, RII Uehling (preregistered `PREREGISTRATION-cutoff-zeta-rii.md`, `cutoff_zeta_rii.py`)
T1 continuous cutoff from the degree balance. Dilatation invariance gives a measure dk/k, hence a log with a cutoff ratio, but not its constant. To hit the C VI 196 cm^-1 at order (Z alpha)^4 the Welton log must be L* = 4.178, i.e. the ratio is shifted by c = 2.079 from ln(1/(Z alpha)^2) = 6.257. Bethe's ln k0 - 19/30 = 2.351 (literature). The balance does not determine this constant. Prediction (c about 2.1, not derivable) held; negative as a derivation. The gap between 2.079 and 2.351 is the omitted higher orders.
T2 strand-level sum S_N = sum 1/[n]_q at q0: 2.8408 (N=10), 3.5370 (N=100), 3.5370174181 (N=1000 and 10000). Converges, bounded by q/(q-1) = 10.09, so no log growth. A log of a scale ratio needs q -> 1 (S_N ~ ln N + gamma). A Mellin or zeta regularisation of the same sum cannot create growth the partial sums lack. Scope-(b) for this family: the proved invariant is [n]_q >= q^(n-1) for q > 1.
T3 RII Uehling. Of 14 preregistered comparisons only h/pi vs 1/15 matched (0.066546 vs 0.066667, relative 0.18 percent), h = q0 - 1/q0. Preregistered as uninformative (about 25 percent chance of at least one hit among 14), the match is not an identity (q0 is pinned far tighter than 0.18 percent), and 1/15 enters QED through the Feynman integral of x^2 (1-x)^2, not through q0. It is NOT proposed as a derivation; recorded so nobody rediscovers it as a discovery.
Net: no loop, log or cutoff is derivable from the corpus objects tried. No Lean class lands, nothing wired.

## 10. Per-ion scores against the hydrogen thread's targets (`score_ions.py`)
Targets from the hydrogen thread (Dirac minus NIST theory, Yerokhin-Shabaev). Prediction columns in cm^-1, orders (Z alpha)^4 / ^5 / ^6 (^6 only for 1s, A60 = -30.924 literature):
C VI 1s: 183.24 / 198.06 / 195.62 vs 195.87-196.04 (ratio 0.998). O VIII 1s: 493.83 / 556.27 / 543.99 vs 545.68-546.28 (ratio 0.996; leading-log O/C ratio 2.72 vs data 2.786, order-6 prediction 2.781). Cl XVII 2s: 754.1 / 1092.3 (order 5 only, the n=2 sixth-order constants are not used) vs 977 for the 2p3/2-2s1/2 line: ratio 1.12, high; at Z = 17 the series in Z alpha = 0.124 is poorly convergent and the 2s sixth-order terms are large and negative, so this is not a failure of the formula, and 2p3/2 is not exactly zero. All constants are literature inputs.
