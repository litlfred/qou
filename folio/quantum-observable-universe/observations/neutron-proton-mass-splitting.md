The :refterm[proton]{#categorical-proton} has quark content $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ and the :refterm[neutron]{#categorical-neutron} has $\mathfrak{u}\mathfrak{d}\mathfrak{d}$. At the quark level the crossing types evaluate as

- $\mathfrak{u}\mathfrak{u}$: same-type $\to \sigma$ (eigenvalue $q$);
- $\mathfrak{d}\mathfrak{d}$: same-type $\to \sigma^{-1}$ (eigenvalue $q^{-1}$);
- $\mathfrak{u}\mathfrak{d}$: mixed $\to \tfrac{1}{2}(\sigma + \sigma^{-1})$.

For a quark ordering $K$, the **quark-ordering traced volume** $\Phi(K)$ is the Hecke traced volume of that ordering, with each strand paired with every later strand, at the Markov parameter $z = q^3/(q^2+1)$:

$$
  \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d}) = \log\left\lvert \frac{(z q^2 + 2q - z)(q^2 - 2zq - 1)}{4q^2} \right\rvert,
  \qquad
  \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) = \log\left\lvert \frac{(q^2+1)^2 (q^2 - zq - 1)}{4q^3} \right\rvert .
$$

Passing from $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ to $\mathfrak{u}\mathfrak{d}\mathfrak{d}$ replaces one $\mathfrak{u}\mathfrak{u}$ crossing by one $\mathfrak{d}\mathfrak{d}$ crossing and changes the traced volume by $\Delta\Phi = \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) - \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d})$.

Assume $(\mathrm{H}_\alpha)$: a change of the quark-ordering traced volume is converted to energy by the nuclear binding scale $\alpha = m_e \times 8G$, as $\alpha\,\lvert\Delta\Phi\rvert$. Under $(\mathrm{H}_\alpha)$, the **model neutron--proton mass splitting** is

$$
  \Delta m
  := \alpha \cdot
    \bigl\lvert
      \Phi(\mathfrak{u}\mathfrak{d}\mathfrak{d}) -
      \Phi(\mathfrak{u}\mathfrak{u}\mathfrak{d})
    \bigr\rvert .
$$

$(\mathrm{H}_\alpha)$ is a named hypothesis and is pending; the evaluation of $\Delta m$ at $q_0$ and its comparison with the measured splitting are in [the comparison remark](#rem:neutron-proton-mass-splitting-comparison).

**Sign of the splitting.** On the $\gamma\gamma$ base the convention-D trace gives $m_n - m_p$ proportional to $w_d - w_u$, where $w_d$ and $w_u$ are the pivotal weights of the down and up lines. [Beta decay](#def:beta-decay-skein) inserts a positive braid for $\beta^-$, so the $\beta^-$ lepton–quark exchange is a positive crossing. That puts $\mathfrak{d}$ and $e^-$ on the $K = q$ line, so $w_d = q > q^{-1} = w_u$ and the neutron is heavier for $1 < q \le 23/20$. Lean: `QOU.Nuclear.NPSplittingSign.np_pos_of_positive_betaMinus`. The size of the splitting is not fixed by this.
