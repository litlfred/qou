The energy of a beta decay could be read off as a loss of length. Write the $A = Z + N$ nucleons of a nucleus in a row, $t_0, \ldots, t_{A-1}$ with each $t_i \in \{p, n\}$. Let every pair cross once, in the order of the half twist. This gives the element

$$
  \mathcal{G}(t_0, \ldots, t_{A-1}) = \prod_{\ell=0}^{A-2}\ \prod_{j=\ell}^{0} \bigl(\sigma_j + d(t_j, t_{\ell+1})\bigr)
$$

of the :refterm[Hecke algebra]{#meqou-annexes:hecke-algebra} $H_A(q)$. Put $h = q - q^{-1}$, and take $d(p,p) = 0$, $d(n,n) = -h$ and $d(p,n) = d(n,p) = -\tfrac12 h$. These are the numbers of the [typed crossing operator](#meqou-standard-model:def:typed-crossing-operator) with $p$ in the place of the up quark and $n$ in the place of the down quark. That operator is defined for quarks. Its use for nucleons is an assumption.

Let $\mathcal{G}$ be the element of the parent, and $\mathcal{G}^{(k)}$ the element of the daughter in which neutron $k$ has become a proton. Let $\lVert x \rVert_1$ be the sum of the absolute values of the coefficients of $x$ in the basis $T_w$, and let $\mathrm{tr}_M$ be the :refterm[Markov trace]{#meqou-annexes:markov-trace}. The proposal is

$$
  Q = N\, m_e \sum_k w_k\, \Delta_k,
  \qquad
  \Delta_k = \lVert \mathcal{G} \rVert_1 - \lVert \mathcal{G}^{(k)} \rVert_1,
$$

where the sum runs over the $N$ neutrons and $m_e$ is the electron mass. The weights $w_k$ have sum $1$ and are proportional to $\sqrt{\lvert \mathrm{tr}_M(\delta_k^2) \rvert}$, with $\delta_k = \mathcal{G} - \mathcal{G}^{(k)}$.

The proposal came with three expectations. They were tested with exact fractions at $q = 1.1085$, for every row of two to five nucleons.

1. *Every $\Delta_k$ is positive.* This holds in all $128$ cases. Whether it holds for every row is open.
2. *Neutrons at the edge weigh more than neutrons inside.* This is false. In the row $p\,p\,n\,n\,n$ the middle neutron has the largest weight.
3. *The trace pairing takes both signs on the span of the parent and its daughters.* This depends on the row. For $n\,n$ the pairing is positive there. For some rows of three nucleons it is not.

The number $Q$ also depends on choices that the nucleus does not make. One is the order of the row. The other is the basis in which the length is measured, and it decides even the sign of $Q$. Measure the length with the inverse crossings, in the basis $T_{w^{-1}}^{-1}$. Put $S = -\sigma^{-1}$. Then $S^2 = hS + 1$, as for $\sigma$, and $\sigma + d = -\bigl(S + (-h - d)\bigr)$. The map $d \mapsto -h - d$ exchanges the numbers for $p\,p$ and $n\,n$ and keeps the number for $p\,n$. So protons and neutrons change places, and in the new basis every $\Delta_k$ is negative in the same $128$ cases. No derivation of the formula is known, and none can be complete without a reason for one of the two bases.
