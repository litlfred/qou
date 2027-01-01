**Question.** What closed form does the [gravitational constant](#meqou-geometry-and-mass:def:gravitational-constant) $G_q$ take in terms of the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$, and what does its value in Planck units say?

**Closed $q$-rational form.**

Substituting $c_q = 1/(q-1)$, $\hbar_q = (q-1)/q$ and the cumulative jet-tower entropy $S_{\mathrm{cell}}(q) = (q-1)^2/q^3$ into the definition gives:

$$
  G_q
  \;=\;
  \frac{c_q^3 \cdot \hbar_q}{S_{\mathrm{cell}}(q)}
  \;=\;
  \frac{1/(q-1)^3 \cdot (q-1)/q}{(q-1)^2/q^3}
  \;=\;
  \frac{q^2}{(q-1)^4}.
$$

This is an element of $\mathbb{Q}(q)$ with no transcendental input and no fitted coefficient.

**Planck-unit identity.**

With $\hbar_q / c_q = (q-1)^2/q$:

$$
  G_q \cdot \left(\frac{\hbar_q}{c_q}\right)^2
  \;=\;
  \frac{q^2}{(q-1)^4}
  \cdot
  \frac{(q-1)^4}{q^2}
  \;=\;
  1
$$

identically in $\mathbb{Q}(q)$ for every $q \neq 0, 1$. For an arbitrary cell entropy $S$, the same product $c_q^3\hbar_q/S \cdot (\hbar_q/c_q)^2$ equals $1$ exactly when $S = c_q\hbar_q^3$, and $c_q\hbar_q^3 = (q-1)^2/q^3$. The identity is therefore equivalent to the value of $S_{\mathrm{cell}}$; it adds no constraint beyond it.

**The Planck triple.** The three quantities $(\hbar_q, c_q, G_q)$ define, in the same algebraic units,

$$
  m_P^2 = \frac{\hbar_q c_q}{G_q} = \frac{(q-1)^4}{q^3},
  \qquad
  \ell_P^2 = \frac{\hbar_q G_q}{c_q^3} = q,
  \qquad
  t_P^2 = \frac{\hbar_q G_q}{c_q^5} = q\,(q-1)^2 .
$$

These are rational functions of $q$ alone.

**Relation to Newton's constant.** No field equation in this paper carries $G_q$, so nothing here identifies $G_q$ with Newton's constant. The coupling that would do so is the subject of [the gravitational-coupling conjecture](#conj:gravitational-coupling-fefferman). The constant $G$ in the [Borromean energy scale](#def:binding-scale-catalan) $m_e \cdot 8\,G$ is Catalan's constant, not $G_q$, and [no deep tail has that scale as its prefactor](#prop:gravity-spectral-prefactor).

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall and uses numerical evaluation at the aether deformation parameter $q_0$. In SI units, Newton's constant $G_{\mathrm{Newton}} \approx 6.674 \times 10^{-11}\, \mathrm{m^3\, kg^{-1}\, s^{-2}}$ sets the Planck length, mass and time through $\ell_P = \sqrt{\hbar G / c^3}$, $m_P = \sqrt{\hbar c / G}$ and $t_P = \sqrt{\hbar G / c^5}$. It enters only as an empirical unit chart (stratified length and distance scales). The measured dimensionless ratio $m_P/m_e \approx 2.4 \times 10^{22}$ is not derived in this paper. At $q_0$ (writing $u_0 > 0$ with $u_0^2 = q_0$), the algebraic Planck mass is $m_P = (u_0^2-1)^2/u_0^3 \approx 0.0104$ in the algebraic units above; relating that unit to the electron mass is the open question, not a result.

**Summary.**

In $q$-natural units, $G_q = q^2/(q-1)^4$, and $G_q(\hbar_q/c_q)^2 = 1$ identically for all $q \neq 0, 1$, which is equivalent to $S_{\mathrm{cell}} = c_q\hbar_q^3$.
