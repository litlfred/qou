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

> **Remark.** The factor doubles $((\mathbb{Z}/3)^2, 20(a^2 + b^2))$ and $((\mathbb{Z}/2)^2, 15(a^2 + b^2))$ have no nonzero isotropic elements, so the first two factors have Witt order strictly above two and detect their own orientation signs. The $\mathbb{Z}/6$ Witt glue uses those higher-order classes to lock the two relative orientation bits ($\varepsilon_3 = \varepsilon_2 = \varepsilon_1$), while simultaneous reversal $(\varepsilon_3, \varepsilon_2, \varepsilon_1) \mapsto (-\varepsilon_3, -\varepsilon_2, -\varepsilon_1)$—matching global orientation reversal $c$ on Bring's surface ([the Levi-grading orientation proposition](#prop:levi-grading-sign-is-bring-orientation))—and the sign flip $n \mapsto -n$ remain exact symmetries of the glue.
