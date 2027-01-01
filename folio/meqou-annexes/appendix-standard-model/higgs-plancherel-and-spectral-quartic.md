Let $R$ be a commutative ring and let $q, q^{-1} \in R$ satisfy $q q^{-1} = 1$. Put $h := q - q^{-1}$, $[2]_q := q + q^{-1}$ and $[3]_q := q^2 + 1 + q^{-2}$.

1. **Identities for the quantum integer $[3]_q$.** In $R$,
   $$
   [3]_q - 3 = h^2, \qquad [2]_q^2 = [3]_q + 1, \qquad [3]_{q^{-1}} = [3]_q,
   $$
   $$
   1^2 + [2]_q^2 + 1^2 = 6 + h^2, \qquad 2^2 + [2]_q^2 + 2^2 = 12 + h^2, \qquad 2[3]_q - 6 = 2h^2.
   $$

2. **Power sums of three equal entries.** For every $y \in R$,
   $$
   (y + y + y)^2 = 3\,(y^2 + y^2 + y^2).
   $$

3. **A seven-term Lagrange identity.** For all $a, b, c \in R$,
   $$
   7\bigl(3 a^2 + 3 b^2 + c^2\bigr) - \bigl(3 a + 3 b + c\bigr)^2 = 9\bigl(a - b\bigr)^2 + 3\bigl(a - c\bigr)^2 + 3\bigl(b - c\bigr)^2.
   $$

4. **The square of $[3]_q$ and a cleared quadratic relation.** In $R$,
   $$
   [3]_q^2 - 9 = h^2 \bigl(6 + h^2\bigr),
   $$
   and for all $m, v, \mu \in R$ satisfying $6 m = [3]_q v$ and $m^2 = \mu v^2$,
   $$
   36\,\mu\,v^2 = [3]_q^2\,v^2.
   $$

*Reading.* These identities are used in the Standard Model dictionary as follows; the reading is interpretation, not part of the theorem. Here $h$ is the balanced Hecke skein parameter of [the gauge action groupoid](#meqou-foundations:def:gauge-action-groupoid), $[2]_q$ and $[3]_q$ are the spin-half and spin-one quantum dimensions of the coordinate representation ring of Woronowicz \cite{woronowicz1987} entering [the categorical Lagrangian](#meqou-foundations:def:categorical-lagrangian) and [the electroweak triplet identification](#meqou-standard-model:ident:electroweak-higgs-torus-link-triplet), and the sums in item 1 are three-strand Hecke quantum-dimension sums, with $2[3]_q - 6$ the cleared deviation from the classical ratio $1/2$. In item 2, $y$ is one of $N_c = 3$ equal colour eigenvalues in the top-dominated symmetric pairing of [the even-strand generation module](#prop:even-strand-generation), and the identity is the ratio of quadratic to quartic trace in the finite spectral action of Chamseddine, Connes and Marcolli \cite{chamseddine-connes-marcolli2007}. In item 3, $a, b, c$ are the squared third-generation Yukawa eigenvalues $y_t^2, y_b^2, y_\tau^2$ over three up-type colours, three down-type colours and one charged lepton in $\Lambda^{\mathrm{even}} K^5 = \mathbf{1} \oplus \Lambda^2 \mathbf{5} \oplus \overline{\mathbf{5}}$. In item 4, $6 m = [3]_q v$ is read as the spin-one Plancherel relation for the Higgs mass $m = m_H$, and $m^2 = \mu v^2$ with $\mu = 2\lambda$ as the quartic normalisation of Degrassi et al. \cite{degrassi2012} (radiative mechanism: Coleman and Weinberg \cite{coleman-weinberg1973}).
