The energy scale $E_0 = m_e\,c_q^2\,\hbar_q$ is a candidate scale built from CAL-1 ($m_e$) and CAL-2 ($q_0$) alone; it is not derived as the map from Hecke energy to MeV. It consumes no $\beta$-decay calibration. Since the owner ruling of 2026-12-04 it is the backup of convention U-1 stated below, whose unit is the electron's class unit $m_e/f = E_0/u$; every quantity scaled by either holds in that convention.

## Candidate form

$$
  \boxed{
  E_0
  =
  m_e \cdot c_q^2 \cdot \hbar_q
  =
  \frac{m_e}{(q-1)^2} \cdot \frac{q-1}{q}
  =
  \frac{m_e}{q(q-1)}
  }
$$

At $q_0 \approx 1.110$, $E_0 \approx 4.186$ MeV.

This form is not derived from CAL-1/2/3. In a linear energy chart calibrated by CAL-1, the MeV unit is $m_e/e_E$, where $e_E$ is the electron's categorical weight in the same pipeline; $E_0$ is that unit only if $e_E(q) = q(q-1)$, which vanishes at $q = 1$. No electron weight in the corpus vanishes there, so $E_0$ is not the unit of any existing pipeline (`QOU.Transcendental.Observations.E0ScaleChart`: `scale_ne_of_regular_electron`, `tauE_chart_ne_e0`, `massChart_ne_e0`).

**Convention U-1 (owner ruling 2026-12-04).** The mass identity ([mass identity](#def:mass-identity)) reads the electron on its braid class, the Hopf link. Its class mass splits into a rewrite part and a free part,

$$
  \frac{[4]}{q^3} = \frac{q^4-1}{q^4} + \frac{(q^2+1)^2}{q^6},
  \qquad
  f(q) = \frac{q^2(q^2-1)}{q^4+1} = q(q-1)\,u(q),
  \quad u(q) = \frac{q(q+1)}{q^4+1},
$$

where $f$ is the rewrite share of the electron's mass, a link invariant that is even in $q$, and $u(1) = 1$ (`QOU.Observations.E0BraidClassUnit`). U-1 takes the unit to be the scale whose rewrite share is $m_e$, namely $m_e/f$. The form $E_0 = m_e/(q(q-1))$ is its truncation $u \to 1$ and is kept as the documented backup. The truncation is also what breaks the symmetry $q \mapsto -q$ of the Hecke algebra: $f$ respects it and $q(q-1)$ does not (`QOU.Observations.E0ParityNoGo`). U-1 is a convention, chosen by structure; the electron's open word $\sigma_0\sigma_1\sigma_0$ is reduced, and the rewrite comes from closing it.

## What the pole does

The scored $\beta$-decay amplitude is the weak flavour split
$\varepsilon(q) = (q^2-1)\,P(q)/\bigl(q^4(q^2+1)^3\bigr)$ with
$P = q^{12} - 3q^{10} + 3q^8 - 5q^6 + 3q^4 - 3q^2 + 1$, and $\mathfrak{Q}_\beta = \lvert\varepsilon\rvert\,E_0$.
Since $P(1) = -3$, $\varepsilon$ vanishes to first order at $q = 1$. The pole $1/(q-1)$ of $E_0$ cancels that zero:

$$
  \frac{\varepsilon(q)}{q(q-1)} = \frac{(q+1)\,P(q)}{q^5(q^2+1)^3} \;\longrightarrow\; -\tfrac{3}{4} \quad (q \to 1).
$$

So the factor $q - 1$ of $e_E$ is exactly what keeps $\mathfrak{Q}_\beta$ finite in the classical limit; under U-1 it is the zero of the rewrite share $f$. Any unit $m_e/\bigl((q-1)g(q)\bigr)$ with $g(1) \neq 0$ does the same; U-1 has $g = q\,u(q)$, and $\mathfrak{Q}_\beta/m_e \to -\tfrac34$ at both $q = 1$ and $q = -1$.

Two classical limits are recorded as readings, and which one is right is an open modelling choice:

1. **Finite.** With U-1 (or any $g$ with $g(1) \neq 0$), $\lvert\mathfrak{Q}_\beta\rvert \to \tfrac34\,m_e\,/\,g(1)$, which is $\tfrac34\,m_e$ for U-1 and for its backup $E_0$.
2. **Vanishing.** With the free-electron unit $m_e/\tau_e$, $\mathfrak{Q}_\beta/m_e = (q-1)(q+1)P/\bigl(q^7(q^2+1)(q^4+1)\bigr) \to 0$.

**Input-error propagation.**
The input errors are CAL-1 $\sigma_{m_e}/m_e \approx 0.3$ ppb and CAL-2 $\sigma_{q_0}/q_0 \approx 1.22$ ppb. The $q_0$ amplification factor is $\partial \ln E_0 / \partial \ln q_0 = (1 - 2q_0)/(q_0 - 1) \approx -11.09$ at $q_0 = 1.110$.

$$
  \sigma_{E_0} / E_0
  \approx
  \sqrt{(0.3\,\mathrm{ppb})^2 + (11.09 \times 1.22\,\mathrm{ppb})^2}
  \approx 13.5\,\mathrm{ppb}.
$$

This yields $\sigma_{E_0} \approx 5.7 \times 10^{-8}$ MeV. This error is negligible at the keV scale of $\beta$-decay observables.

## Calibration-cross-check

A historical calibrated $E_0$ definition used the measured $\mathfrak{Q}_\beta$ as input via $E_0^{(\text{cal})} = \mathfrak{Q}_\beta^{\text{CODATA}} / \lvert\Delta(\mathrm{net})\rvert \approx 4.155$ MeV. This form is no longer used in the prediction pipeline, because it consumes the measured value rather than predicting it.

The candidate $E_0 \approx 4.186$ MeV and the cross-check $\approx 4.155$ MeV differ by 0.74%. One reading attributes the gap to the brane-tower truncation residual at $N=0$, which the structural bound puts at $O(\hbar_q^2/(1 - \hbar_q^2)) \approx 1\%$; this reading is not a derivation of the gap.

## A Planck-unit reading

$$
  m_e \cdot c_q^2 \cdot \hbar_q
  =
  \frac{m_e \cdot c_q^2}{t_P},
  \qquad
  t_P = \frac{1}{\hbar_q} = \frac{q}{q-1}.
$$

Read this way, $E_0$ is the electron's rest energy per information-theoretic Planck time. The reading is not dimensionally consistent: with $c_q$ a speed and $\hbar_q$ an action, $m_e c_q^2 \hbar_q$ has the dimension of energy times action, not energy, and $1/\hbar_q$ is not a time (`QOU.Transcendental.Observations.E0PlanckReading.e0_not_energy`, `inv_hbar_not_time`). The only energy linear in $m_e$ built from $c_q$, $\hbar_q$ and $G_q$ is $m_e c_q^2 \approx 42.25$ MeV (`energy_monomial_unique`).

The corpus also carries a second Planck time, $t_P^2 = q(q-1)^2$ from $G_q = c_q^2/\hbar_q^2$; the two differ for $1 < q < 3/2$ (`planck_times_differ`), so "one Planck tick" does not name a single quantity.

A further reading writes $E_0/m_e = \sum_{k \geq 2} q^{-k}$, the $q^{-1}$ eigenvalue channel of $\sigma^{-1}$ summed over the powers that can be rewritten (`e0_resolvent`). It is a reading; it does not derive $E_0$.

## Historical calibration by free neutron decay

The free neutron decay $n \to p + e^- + \bar\nu_e$ involves one crossing change $\mathfrak{d} \to \mathfrak{u}$ inside one nucleon. Dividing the measured Q-value $\mathfrak{Q}_\beta = 0.782$ MeV by the dimensionless Hecke NF difference $\lvert\Delta\mathrm{net}\rvert \approx 0.188$ gives $E_0 = \mathfrak{Q}_\beta / \lvert\Delta\mathrm{net}\rvert \approx 4.179$ MeV. This uses a measured value and is kept as a record, not as a calibration.

## Calibration inputs in Planck units

Using the three $q$-constants $c_q, \hbar_q, t_P$, the categorical three-calibration inputs become:

| Input | $H^k$ degree | What it fixes | In $q$-Planck units |
|-------|:-----------:|--------------|---------------------|
| $m_e$ | $H^0$ | The mass unit | $E_0/(c_q^2 \hbar_q)$ (the size, in convention U-1) |
| $m_\mu/m_e$ (proxy for $\mathfrak{D}_\beta$) | $H^1$ | $q_0$ | The shape (dimensionless) |
| $\mathfrak{D}_\pi$ (proxy $m_\pi$) | $H^2$ | The orthogonal meson scale (CAL-3) | A ratio; fixes no unit |

Once $q_0$ is fixed, $c_q$, $\hbar_q$, $t_P$, and $G_q$ are determined. A candidate scale such as $E_0$ would set the correspondence between the $q$-Planck system and SI units; which scale does so is not fixed by CAL-1/2/3, and convention U-1 selects the class unit $m_e/f$, with $E_0$ its backup. Reading the $1\%$ residual between the tower-summed and order-zero scales as the brane-tower contribution is an interpretation, not a derivation.
