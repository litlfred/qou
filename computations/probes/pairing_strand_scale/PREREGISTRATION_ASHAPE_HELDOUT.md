# Preregistration 21 — held-out stress test of the omega(A)/A shape (prereg 20 follow-up)

Refs #12121 (qou-r6r0). Scope (a), nothing wired. Committed before the probe runs. Observed Delta3 (AME2020) is comparison only.

## Design
Held-out bins: 8 equal-log-width bins over A 17-400 (not the three bands used before). Observed = median Delta3 per bin (min 15 points; fewer -> bin reported, not scored). Shell intervals of the HO filling (closed shells at A = 2*k(k+1)(k+2)/3 = 4,16,40,80,140,224,336).
Candidates: shape f(A) = omega(A)/A (step omega as in prereg 20), smooth variant omega_s(A) = (k+1)(k+2)/2 with real k solving k(k+1)(k+2)/3 = A/2, controls A^(-1/2), A^(-1/3), flat. One global scale per candidate is allowed (median of obs/f), no other freedom; the pairing level in prereg 20 fixed the shape only.

## Trials (6)
- H1 absolute level (no free scale): Delta_pred = dim_q(27)*eps*omega(A)/(2A) with 13.21 MeV (prereg 19 E1) vs observed per bin; pass if all scored bins within 25 %.
- H2 step omega: coefficient of variation (CV) of obs/f over scored bins; pass if CV <= 15 % and below the three controls' CVs.
- H3 smooth omega_s: same CV test.
- H4 controls A^(-1/2), A^(-1/3), flat: CV reported (not pass/fail).
- H5 neighbouring-isotope staggering inside shell intervals: within each shell interval with >= 15 points, log-slope of observed Delta3 vs A compared to the step-omega prediction -1 (pass if |slope - (-1)| <= 0.5 per interval).
- H6 bump check: observed/pred at the bins covering A 100-150 and >220, scale from all bins; pass if both within 15 %.
Prediction: H2 fails or is marginal (prior finer-bin tests showed the +25 % bump at 100-150 and the drop >220), H3 improves on H2, H1 fails, H5 mixed.
