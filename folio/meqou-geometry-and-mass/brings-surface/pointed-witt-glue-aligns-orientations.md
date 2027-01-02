*In the pointed metric-group setting of [the Witt-glue sign-blindness proposition](#prop:pointed-witt-glue-sign-blindness) on $G = (\mathbb{Z}/3) \times (\mathbb{Z}/2) \times (\mathbb{Z}/30)$, assign independent orientation signs $\varepsilon_3, \varepsilon_2, \varepsilon_1 \in \{+1, -1\}$ to the three factors via*

$$
  q_{\varepsilon_3, \varepsilon_2, \varepsilon_1}(a, b, n)
  \;=\;
  20\,\varepsilon_3 a^2 + 15\,\varepsilon_2 b^2 + \varepsilon_1 n^2 \;\in\; \mathbb{Z}/60.
$$

*Then the diagonal cyclic subgroup $H_n = \{j \cdot (1, 1, n) : j \in \mathrm{Fin}\,6\}$ is isotropic for $q_{\varepsilon_3, \varepsilon_2, \varepsilon_1}$ if and only if*

$$
  \varepsilon_3 = \varepsilon_2 = \varepsilon_1
  \qquad\text{and}\qquad
  n = \pm 5 \;\text{in}\; \mathbb{Z}/30.
$$

> **Scope.** In contrast to the order-two condensed quotient $(\mathbb{Z}/5, 2k^2/5)$, the first two factors $(\mathbb{Z}/3, 20a^2/60)$ and $(\mathbb{Z}/2, 15b^2/60)$ have Witt classes of order greater than two (their orthogonal doubles $20(a^2 + b^2) \equiv 0 \pmod{60}$ on $(\mathbb{Z}/3)^2$ and $15(a^2 + b^2) \equiv 0 \pmod{60}$ on $(\mathbb{Z}/2)^2$ admit no nonzero isotropic element and hence no Lagrangian). The $\mathbb{Z}/6$ Witt glue uses those higher-order classes to fix the two relative orientation bits ($\varepsilon_3 = \varepsilon_2 = \varepsilon_1$), while reversing all three orientations simultaneously (matching global orientation reversal $c$ on Bring's surface in [the Levi-grading orientation proposition](#prop:levi-grading-sign-is-bring-orientation), which sends the order-two condensed class to its negative, equal to itself) and flipping the third-factor sign $n \mapsto -n$ both preserve the glue. Thus one global orientation bit and the sign of the Levi grading stay open.
