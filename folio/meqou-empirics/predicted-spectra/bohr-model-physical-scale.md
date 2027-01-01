*In the setting of [the Bohr model from the scale balance](#prop:bohr-model-from-scale-balance), let $m, \hbar, c, \alpha \in K$ with $\hbar$ a unit, and assume the two scale hypotheses*

$$
  2 m \tau = \hbar^2, \qquad \kappa = \alpha\,\hbar\, c .
$$

*Then $2E_1 = -\alpha^2 m c^2$ and $m\,\alpha\, c\, r_1 = \hbar$; $m\alpha c$ is a unit; and for every $n$ that is a unit in $K$, $2n^2E_n = -\alpha^2 m c^2$ and $m\alpha c\, r_n = n^2\hbar$. So the ground level is $E_1 = -\tfrac12 \alpha^2 m c^2$, the levels are $E_n = -\alpha^2 m c^2/(2n^2)$, and the radii are $r_n = n^2 a_0$ with $a_0 = \hbar/(m c \alpha)$.*

**Proof.** Multiply the level identity $4\tau E_1 = -\kappa^2$ by $m$. The first hypothesis turns $4 m\tau$ into $2\hbar^2$, and the second turns $\kappa^2$ into $\alpha^2\hbar^2c^2$, so $\hbar^2(2E_1 + \alpha^2 m c^2) = 0$. Since $\hbar$ is a unit, $2E_1 = -\alpha^2 m c^2$. For the radius, multiply $\kappa r_1 = 2\tau$ by $m$: the left side is $m\alpha\hbar c\, r_1$ and the right side is $2m\tau = \hbar^2$, so $\hbar(m\alpha c\, r_1 - \hbar) = 0$ and $m\alpha c\, r_1 = \hbar$. Since $\hbar$ is a unit, so is $m\alpha c$ (it divides $\hbar$), so $a_0 = \hbar/(mc\alpha)$ is defined and $r_1 = a_0$. For the other levels, $2n^2E_n = 2E_1 = -\alpha^2mc^2$ by $n^2E_n = E_1$; for the other radii, $m\alpha c\, r_n = n^2\, m\alpha c\, r_1 = n^2\hbar$ by $r_n = n^2 r_1$. $\square$

Read physically, $\alpha^2 m c^2$ is the Hartree energy and $a_0$ the Bohr radius. Neither hypothesis is derived here. In this paper $m = m_e$ is the calibration unit CAL-1, and $\alpha$ is the Hecke expression $\alpha_{EM} = 1/(q\,[9]_q\,[10]_q)$ evaluated at $q_0$ ([electromagnetic coupling](#meqou-standard-model:prop:em-coupling-projection)); the hypothesis that ties $\tau$ to them is item (3) of [the closure of the Bohr model](#rem:bohr-model-closure), and the one that ties $\kappa$ to them, $\kappa = \alpha\hbar c$, is not derived.
