# Preregistration: spin-orbit strength C and orbit-orbit coefficient D from the ribbon twist

Written 2026-12-04 before any run of `spin_orbit_from_twist_probe.py`. Bean `qou-jn4w`
(shell follow-up "Next 1-2" of `docs/audits/2026-12-04-shell-and-coulomb-attribution.md`,
PR #11271). Nothing is wired. AME2020 enters only as the comparison boundary.

Convention (as in that audit, units of hbar*omega): e = n + 3/2 + D l(l+1) + C (l.s).

## Literature (read before deriving)

- Mayer, Phys. Rev. 75 (1949) 1969; Haxel, Jensen, Suess, Phys. Rev. 75 (1949) 1766:
  spin-orbit added by hand to the oscillator; strength not derived.
- Nilsson (1955) / modified oscillator: V = (1/2)hw rho^2 - hw k {mu(L^2 - <L^2>_N) + 2 L.S},
  <L^2>_N = N(N+3)/2. So C = -2k, D = -k mu (centroid-subtracted). Fitted values quoted in
  Raychev et al. for 208Pb: k = 0.07 (N >= 4), k mu = 0.024. So C_MHO = -0.14, D_MHO = -0.024,
  ratio C/D = 5.83.
- Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931, nucl-th/9709034: the
  u_q(3) > so_q(3) q-oscillator, E = hw {[n] q^(n+1) - q(q - 1/q)/[2] [l][l+1]};
  expansion E = hw {n + tau (n(n+1) - l(l+1)) + O(tau^2)}, q = e^tau. The l^2 term is
  generated; the spin-orbit kappa is a free constant. Their tau fitted to the MHO: 0.021948.
- Strutinsky (1967); Brack et al. (1972): smoothing as in the sibling probe.

## Derivation candidate (Reading R-J)

Two facts in the corpus, one identification.
1. Ribbon twist on spin j: theta_j = q^(j(j+1)) (JW scalar (-1)^n A^(n(n+2)), A = q^(1/4)).
2. The q-oscillator rotational term -q(q - 1/q)/[2] [l][l+1] equals -ln(theta_l) = -tau l(l+1)
   at order tau (test A checks this).
Reading R-J: the spin strand rides on the same ribbon, so the rotational term sees the total
angular momentum J = L + S: replace [l][l+1] by [j][j+1] - [1/2][3/2]. At order tau this gives
C = -2 tau, D = -tau, tau = ln q0 = 0.10434, with no free number. The identification "the
oscillator deformation parameter is q0" is the Reading; the energy unit is hbar*omega.

## Tests

A (exact, sympy). The O(tau) coefficient of -q(q-1/q)/[2] [l][l+1] is -l(l+1); and in R-J the
ratio of the l.s and l(l+1) coefficients is exactly 2 at O(tau). Expected PASS.

B (R-J exact q-forms at q = q0, full q-oscillator incl. [n] q^(n+1)). Gap criterion as in
`framing_spin_orbit_magic_probe.py`: the 7 largest gaps in cumulative filling up to 184,
hits and false positives counted. Also Strutinsky dE (gamma = 1.2 hw, M = 2) at 28, 50, 82, 126
and the heavy-band (A > 40) RMS of the detrended residual after adding the shell correction.
Prediction: FAIL (fewer than 6/7 hits, heavy RMS not lowered), because tau = ln q0 is about 4.75
times the tau fitted to the MHO.

C (R-Jsub: same strengths in Nilsson centroid form, e = n + 3/2 - 2 tau l.s - tau(l(l+1) - n(n+3)/2),
no stretch). Same scores. Prediction: FAIL; |D| = 0.104 is about 4.3 times |D_MHO|, so high-l
intruders drop across a whole shell.

D (comparison only). C_RJ / C_MHO, D_RJ / D_MHO, and C/D = 2 against 5.83. Reported, no pass.

E (diagnostic, not a test, nothing adopted). For the R-Jsub family with tau' in a scan, the
tau' range giving >= 6/7 hits with at most 1 false positive, its width, and whether ln q0 is in
it. A window is not a derivation and no point of it is chosen.

Pass/fail reported as measured.
