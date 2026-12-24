# q-Bethe log with a q-Gamma continuum weight at real q (preregistration)

2026-12-14, before any code. Owner card: "Try the U_q(su(1,1)) Askey-Wilson continuum next? -> Yes".
Follows `../lamb_continuum_plancherel/` (continuum weight = |Gamma(1 + i eta)|^2, eta = 1/k).

## Construction (one choice, stated now)
At real q > 1 put p = 1/q in (0, 1). The q-analogue of the so(2,1) continuous-series weight is
the q-Gamma weight |Gamma_p(1 + i eta)|^2 = (p; p)_inf^2 / |(p^{1 + i eta}; p)_inf|^2 (Jackson
q-Gamma; the Askey-Wilson weight family has this structure, Gasper and Rahman ch. 6-7, from
memory). Replace |Gamma(1 + i eta)|^2 by it in the continuum dipole density and keep everything
else (bound strengths, energies, the exp(-(4/k) arctan k) factor) classical:
  df_q/dE = df/dE * |Gamma_p(1 + i/k)|^2 / |Gamma(1 + i/k)|^2.
Then ln k0(q) is the same ratio of moments as in `../lamb_bethe_log_exact/`.

## Predictions
P1 (limit). ln k0(q) -> 2.98412855576549761 as q -> 1 (q = 1.01, 1.001, 1.0001 monotone approach).
P2 (size at q0). |ln k0(q0) - 2.98413| > 0.03 (more than 1 %). Reason: |Gamma_p(1 + i eta)|^2 is
  periodic in eta with period 2 pi / ln q0 = 59.4 and does not decay like e^{-pi eta}, so the low-k
  continuum is reweighted strongly. A 1 % shift in ln k0 moves the C VI Lamb shift by about 1.2 %,
  outside the 0.2 to 0.4 % agreement of the standard series; so P2 holding means this deformation
  is ruled out at atomic scale (the q-structure must be invisible there, as kappa = 1 already says).
P3 (sum rules). The Thomas-Reiche-Kuhn sum (= 1 classically) is not 1 at q0 (off by more than 1 %):
  deforming the weights alone breaks completeness.

No fitted parameter; q0 from the precision module. Nothing wired.
