Let $n = |\lambda| + |\mu|$ and take $n$ *even* letters $x_1 < \cdots < x_n$ and $n$ *odd* letters $y_1 < \cdots < y_n$. A *super tableau* is a filling weakly increasing along rows and down columns in which no even letter repeats down a column and no odd letter repeats along a row \cite{berele-regev1987}. With odd letters only, it is a transposed semistandard tableau.

*Stembridge's identity* \cite{stembridge2002}. Let $\delta = (n-1, \ldots, 0)$, and let $\varepsilon(\gamma, \eta) = \operatorname{sgn} w$ if $\gamma = \eta \circ w$ for a permutation $w$, else $0$. For a skew shape $\nu/\kappa$ and a diagram $\beta$ with at most $n$ cells, the sum of $\varepsilon(\operatorname{wt} T + \delta, \beta + \delta)$ over semistandard $T$ of shape $\nu/\kappa$ with entries $\le n$ is $c^{\nu}_{\kappa\beta}$. A sign-reversing Bender–Knuth involution cancels the other terms. For $\kappa = \emptyset$ it is $1$ if $\nu = \beta$, else $0$.

*Two ways to sum.* Sum $\varepsilon(\operatorname{wt}_x T + \delta, \lambda + \delta)\, \varepsilon(\operatorname{wt}_y T + \delta, \mu + \delta)$ over super tableaux $T$ of shape $\nu$, with $\operatorname{wt}_x$, $\operatorname{wt}_y$ the even and odd letter counts.

1. Even letters first: they fill a diagram $\kappa \subseteq \nu$, and the odd letters fill $\nu/\kappa$, a transposed filling of $\nu'/\kappa'$. Stembridge's identity leaves only $\kappa = \lambda$, and the sum is $c^{\nu'}_{\lambda'\mu}$.
2. Odd letters first: they fill $\kappa$, so $\kappa'$ is filled semistandardly, and only $\kappa' = \mu$ survives. The sum is $c^{\nu}_{\mu'\lambda}$.

The sums agree, since the weight distribution does not depend on the order. Exchange an even letter with an adjacent odd one; the cells holding them form ribbons. In the order even before odd, every cell but the north-east end of each ribbon is forced; in the order odd before even, every cell but the south-west end. The ends are equinumerous, so relabelling is a weight-preserving bijection. Hence $c^{\nu'}_{\lambda'\mu} = c^{\nu}_{\mu'\lambda}$.

Replacing $\mu$ by $\mu'$ gives $c^{\nu'}_{\lambda'\mu'} = c^{\nu}_{\mu\lambda}$, and $c^{\nu}_{\mu\lambda} = c^{\nu}_{\lambda\mu}$ by the same double count with even letters only, the two halves exchanged by Bender–Knuth involutions.
