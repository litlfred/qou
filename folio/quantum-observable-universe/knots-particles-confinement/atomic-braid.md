*The **:defterm[atomic braid]{#atomic-braid}** of a neutral atom $(Z, N)$ is the element of $H_{A+Z}(q)$ obtained by assembling $Z$ protons, $N$ neutrons, and $Z$ electrons into a single Hecke algebra with $A + Z$ strands, where $A = Z + N$. The :refterm[crossing coefficients]{#chebyshev-torus-coefficients} are:*

See [Table 1](#tbl:atomic-braid-table1-data).

*Each pair is one crossing. A $\mathfrak{p}\mathfrak{n}$ pair is one crossing whose sign is not fixed: Table 1 gives it the averaged weight $\tfrac{1}{2}(\sigma + \sigma^{-1}) = \sigma - \tfrac{1}{2}(q - q^{-1})$. Fixing a sign at every $\mathfrak{p}\mathfrak{n}$ crossing gives a braid word, whose closure is a :refterm[branch link]{#branch-link}; the atomic braid is the mean of these branches, not the image of a single braid. By linearity of the Markov trace, every trace-derived quantity computed with the averaged weight is the mean of the values on the two closed braids with $\sigma$ and with $\sigma^{-1}$ at that crossing. The columns $c, d$ record the crossing, or for $\mathfrak{p}\mathfrak{n}$ twice its weight, as $c\,\sigma + d$.*

*The **ground-state ordering** is determined by:*

1. *Nuclear ordering: minimize $\Phi_1$ over all permutations of $Z$ protons and $N$ neutrons.*
2. *:refterm[Electron]{#electron-knot} insertion: greedily insert each of $Z$ electrons at the position minimizing $\Phi_1$.*

*Clause 1 is exponential in $A$, and the atomic braid, which carries the electron shell, differs from the nuclear core $\mathcal{B}_K$ ([scope](#rem:atomic-braid-scope)).*

*For hydrogen ($A = 1$): the bare $[e, \mathfrak{p}]$ braid is LP-unstable. The $\mathfrak{p}e$ crossing uses the $\mathcal{B}_3$-dressed eigenvalues $(q^5, -q^{-5})$ instead of the bare $(q^{-1}, -q)$.*
