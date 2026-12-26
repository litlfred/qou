Label a left-handed doublet state by a generation $g \in \{1, 2, 3\}$ and a sign $\epsilon = 2T_3 \in \{1, -1\}$. For every function $f$ of $g$ with values in a commutative ring,

$$
  \sum_{g, \epsilon} f(g)\,\epsilon = 0 ,
$$

because the two signs cancel inside each generation (`weakIsospin_orthogonal_to_generation_grading`). In this sense no function of the generation alone, such as a linking number or a winding number, can carry the weak-isospin sign. A second label is needed.

With the usual charges as input, the module checks the following for one generation with a right-handed neutrino (`gellMannNishijima_hypercharge_and_anomaly_lock`): $Q = T_3 + Y$ in every slot; $2Y = B - L$ on the left-handed doublets; the vanishing of the $\mathrm{SU}(3)^2\mathrm{U}(1)$, $\mathrm{SU}(2)^2\mathrm{U}(1)$, mixed gravitational and $\mathrm{U}(1)^3$ anomalies; and $\operatorname{Tr} T_3^2 = 2$, $\operatorname{Tr} Y^2 = 10/3$, so that $\operatorname{Tr} T_3^2/(\operatorname{Tr} T_3^2 + \operatorname{Tr} Y^2) = 3/8$. These are checks of the standard table, not a derivation of it. For the matter content $\bar 5 \oplus \Lambda^2 5$, which is assumed there and has no right-handed neutrino, the charges follow from one neutral lepton by [the five-strand proposition](#prop:neutral-lepton-fixes-charges), and the anomaly equations are solved in [the Fermat-cubic proposition](#prop:hypercharge-fermat-cubic).

> **Scope.** A map from braids to the sign $\epsilon$ that is independent of the generation is not constructed. The corresponding premise class in the Lean development asks only that all six pairs $(g, \epsilon)$ occur. It is satisfied by the set of pairs itself, and no instance for braids is declared.
