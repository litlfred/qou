This remark records an implication. Its premise has not been adopted.

**Premise.** Suppose the braid action on the aether comes from parallel transport of the Knizhnik--Zamolodchikov connection of the preceding remark, on the two-dimensional fibre $V = \mathbb{C}^2$ and at a generic coupling $\kappa$. Generic means that $q = e^{i\pi\kappa}$ is not a root of unity. Suppose also that the transport is compatible with a Markov trace on the tower of Hecke algebras $H_n(q)$.

**Conclusion.** The trace parameter is then either $q$ or
$$
  z_D = \frac{q^{3}}{q^{2} + 1}.
$$
The value $q$ is the trivial-character trace. It sees no braiding, so the only nontrivial option is the production Markov parameter of convention D.

**Why.** By the Drinfeld--Kohno theorem, the monodromy on $V^{\otimes n}$ is conjugate to Jimbo's $R$-matrix representation. On $V \otimes V$ the image of the generator satisfies the Temperley--Lieb relation $e_0 e_1 e_0 = e_0$ for the idempotents $e_i$ of the quadratic relation. A Markov trace that respects this relation has only two possible parameters, and they are the two values above. The Lean statement is `KZForcesConventionD.markov_param_eq_D_or_q`. The tower itself is constructed in `KZMonodromyTowerInstance`, so the hypothesis class has an instance and the implication is not vacuous.

**Over a family of couplings.** Let $\kappa$ vary. The tower is then defined over the ring $\mathbb{Z}[q, q^{-1}, (q^2+1)^{-1}]$, and specialising at $q = 1$ gives a shadow on the permutation tower. Under that shadow each generator maps to the flip of two tensor factors. This flip is an involution and is not the identity (`KZMonodromyTowerFamily`, `JimboImageTowerPermShadow`). On the geometric side, every branch point of the colour cubic is Morse. At each branch point the deck involution $s \mapsto -s$ of the square-root model swaps the two sheets that meet there and fixes the third (`ColourCubicMorseBranch`, `ColourCubicSquareRootModel`). That this involution is the loop monodromy is classical (Puiseux) and is cited, not formalised.

**Status.** This remark is *conditional*. The implication is proved. Its premise, that the aether connection is the KZ connection on $\mathbb{C}^2$, is a model choice that has not been made. Nothing downstream depends on it. Convention D keeps its current independent footing in the corpus.
