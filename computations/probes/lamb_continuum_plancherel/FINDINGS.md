# Continuum vs modular-double Plancherel: findings

Preregistration `PREREGISTRATION.md` (pushed before the probe). Probe `plancherel_probe.py`,
witness `plancherel.witness.json`. All three predictions held.

- H_A failed, as predicted. Over b in {0.05, ..., 1} and s = c/k, c in {0.05, ..., 2}, the best
  ratio df/dE / mu_b(s) times (1 + k^2)^4 still spreads by a factor 6.25 over k in [0.2, 20].
  The modular-double Plancherel density is not the Bethe-log measure (scope a).
- H_B held to 7e-71: Sommerfeld factor = |Gamma(1 + i/k)|^2 e^{pi/k}, and
  |Gamma(1 + i eta)|^2 = pi eta / sinh(pi eta). The continuum weight is a Gamma weight of the
  so(2,1) principal series; the 1/sinh is |Gamma|^2, not a Plancherel density.
- H_C held: e^{i pi b^2} = q0 needs b = 0.12887(1 - i), |b| = 0.182, neither real nor of
  modulus 1. QOU's real q0 > 1 lies outside the modular double.

Reading. The Bethe-log continuum is the so(2,1) principal series with |Gamma|^2 weights. At
real q > 1 the matching q-object is the continuous series of U_q(su(1,1)), whose weights are
q-Gamma / Askey-Wilson weights with this Gamma limit at q -> 1; that is the next lead and is
untested. a_e needs the same continuum. Nothing wired.
