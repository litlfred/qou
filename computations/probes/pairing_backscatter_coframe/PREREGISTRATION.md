# Preregistration: pairing staggering from back-scatter and the coframe action

Written 2026-12-29, before the probe first ran and before any AME number below was computed.
Thread "Derive pairing staggering for decay Q" (accuracy map 2026-12-29, target 2). Owner direction,
verbatim (2026-12-29 18:50Z): *"derive rules from back scatter / coframe action-- Pairing staggering between
neighbouring nuclei. Odd-odd to even-even β Q is the worst class."*

## Literature first (comparison only; nothing below enters a proof)

- Seniority and quasi-spin: Racah (1943); Kerman (1961); Talmi, *Simple Models of Complex Nuclei* (1993)
  ch. 19-20. Odd-even gap G·Omega/2 at every filling (corpus theorem, `QuasiSpinSeniorityStaggering.lean`).
- Odd-odd residual proton-neutron interaction: Jensen, Hansen and Jonson, Nucl. Phys. A431 (1984) 393;
  Zeldes, Gronau and Lev, Nucl. Phys. 63 (1965) 1; the Gallagher-Moszkowski spin-coupling rule
  (Phys. Rev. 111 (1958) 1282) that production's "signed Nordheim shift" encodes.
- Temperley-Lieb loop value: a closed cup-cap (a like pair coupled to zero, i.e. a strand and its
  back-scatter) has value delta = [2]_q = q + 1/q (Kauffman; Jones). Corpus: `e_sq_smul`, `cupCap_sq`.
- Coframe: on the Heckenberger-Schmudgen calculus Gamma_1(u) the part of dx = theta x - x theta along theta
  is the quantum Casimir less its vacuum value, c(a) = (q^(a+1) + q^(-a-1))/(q + 1/q) - 1 on spin label a,
  and on several commuting strands it is the Casimir of the TOTAL generators
  (`CompactQuantumMetrics/FourDCalculus/ThetaPartIsCasimir.lean`, `run_eq_form`; Majid hep-th/0507271).

## The rule under test (stated before any data)

R. A like pair closed by a cup-cap (back-scatter) returns to label 0 and costs no theta energy. A strand
left open carries label 1 and costs c(1). Proton and neutron strands have different F weight, so they
cannot close on each other by a cup-cap; on an odd-odd nucleus the two open strands couple in frame label to
a in {0, 2}. With the q-dimension (Plancherel) average over that coupling, the theta factors multiply:

    (dim_q(0)(1 + c(0)) + dim_q(2)(1 + c(2))) / (dim_q(0) + dim_q(2)) = (1 + c(1))^2      (identity I)

so relative to even-even an odd-A nucleus costs U·c(1) and an odd-odd one U·(2c(1) + c(1)^2), for one unit U.
In the form B_pair = s_Z P + s_N P + r·[odd-odd] this is P = U c(1)/2 and

    r / Delta = -c(1),   Delta = 2P (odd-even gap),   c(1) = 0.016315775 at the proton q0.

Spin-resolved readings (no average): pn singlet a = 0 gives r/Delta = +2; triplet a = 2 gives
r/Delta = 2 - c(2)/c(1) = -0.678770.

Not derived here and not claimed: the unit U and its A-dependence. Every arm below keeps production's
scale pu = 3 w_tet / sqrt(A) (a labelled Reading, owner card 2026-12-11).

## T1 (exact): identity I

Checked symbolically (sympy) and in Lean over a commutative ring with q·qi = 1. Pass: the identity holds.
Prediction: passes.

## T2 (data, unit-free): the measured odd-odd residual against r/Delta = -c(1)

On AME2020 (measured, non-estimated masses), for every odd-odd nucleus whose 3x3 (Z, N) neighbourhood is
complete: r_est = (D(Z-1,N-1) + D(Z,N) - D(Z-1,N) - D(Z,N-1))/4 with
D(z,n) = B(z,n) - B(z+1,n) - B(z,n+1) + B(z+1,n+1) (smooth mixed term cancels), and Delta_est = mean of the
four three-point gaps at the odd-A neighbours (Z±1, N) (neutron) and (Z, N±1) (proton). Bands A < 40,
40-100, 100-150, >= 150. Reported: median r_est, median r_est/Delta_est per band.
Pass for the averaged rule: |median r/Delta| < 0.05 in every band.
Prediction: FAILS; the literature residual is attractive, r > 0, of order 20/A MeV, so r/Delta > 0.05 at
least in the light bands.

## T3 (score): replace production's odd-odd term by the derived counting

Production arm_4 (two-mass Q, 1009 beta-minus transitions; 2548 binding) has ee +pu, odd-A 0,
oo -pu + dnp with dnp the signed Nordheim shift (6 w_tet/A)(1 + sigma_pn/3). Arms, bulk-phase nuclei only
(production's own pairing domain):

- B0: production.
- C1 (averaged rule): oo -pu(1 + c(1)), dnp removed.
- C0 (no residual, q -> 1 limit of C1): oo -pu, dnp removed.

Reported: 1009 median |dQ|/Q, rms; median and mean residual for the three classes A odd, A even oo -> ee,
A even ee -> oo; 2548 binding median.
Pass for C1: the oo -> ee class median is no worse than B0's by more than 0.5 percentage points AND the
1009 median is no worse by more than 0.2 points.
Prediction: C1 and C0 differ by under 0.1 points (c(1) is small); both FAIL on the oo -> ee class, because
production's dnp carries an attractive residual that the averaged rule does not supply.

Nothing is selected by residual, nothing is fitted, and no arm enters a Derived row. A passing arm may at
most be proposed to the owner as a Conditional comparison column behind a compiled Lean class.
