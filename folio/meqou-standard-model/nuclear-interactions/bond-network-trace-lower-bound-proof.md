*(a)* Both sides are polynomials in $t$ with integer coefficients, so one may work over $\mathbb{C}$ and choose $s$ with $s^2 = t$. Let $\tau = (\tau^1, \tau^2, \tau^3)$ be the Pauli matrices, and for $x \in O$ let $\pi(x) = 1 + s\,x \cdot \tau$ on $\mathbb{C}^2$.

On three strands expand $\sum_{x \in O} \pi(x)^{\otimes 3}$. The terms with one or three factors $x \cdot \tau$ cancel between $x$ and $-x$. Since $\sum_x x^a x^b = 2\delta_{ab}$, the sum is $6 + 2t\sum_{k<l} \tau_k \cdot \tau_l$. The transposition of strands $k$ and $l$ is $(kl) = \tfrac12(1 + \tau_k\cdot\tau_l)$. The antisymmetriser of three strands is zero on $(\mathbb{C}^2)^{\otimes 3}$, so the sum of the three even permutations equals the sum of the transpositions, and $P = 2\sum_{k<l}(kl)= 3 + \sum_{k<l}\tau_k\cdot\tau_l$. So
$$
  \sum_{x \in O} \pi(x)^{\otimes 3} = 6 + 2t\,(P - 3) = 2\,\bigl(t\,P + 3(1 - t)\bigr).
$$

Replace each cell by half of this sum. Then $2^A Z$ is a sum over all $x$, and each summand is a product over the strands without a bond and over the bonds. A strand without a bond gives $\operatorname{tr}\pi(x_u) = 2$. For a bond, $ww^{\mathsf T} = \tfrac12(1 - \tau_1\cdot\tau_2)$ and so
$$
  \operatorname{tr}\bigl((\pi(x_u) \otimes \pi(x_v))\,ww^{\mathsf T}\bigr) = \tfrac12\bigl(4 - 4s^2\,\langle x_u, x_v\rangle\bigr) = 2\,\bigl(1 - t\,\langle x_u, x_v\rangle\bigr).
$$
With $F$ strands without a bond, $2E + F = 3A$. So $2^A Z = 2^{E+F}\,\mathcal N$, where $\mathcal N$ is the sum in (a), and $2^E Z = 2^{2E + F - A}\,\mathcal N = 4^A\,\mathcal N$. Without bonds $\mathcal N = 6^A$.

*(b)* The equation $2E + F = 3A$ gives $2E \le 3A$. Let $\mathcal N(S)$ be the sum for a set $S$ of bonds. Every factor $1 - t\langle x_u, x_v\rangle$ is nonnegative.

Fix a nucleon $v$ with one, two or three bonds and the points of all others, and sum over $x_v \in O$. If the partners have the points $y, y', y''$, the sums are
$$
  6, \qquad 6 + 2t^2\langle y, y'\rangle, \qquad 6 + 2t^2\bigl(\langle y, y'\rangle + \langle y, y''\rangle + \langle y', y''\rangle\bigr).
$$
Among three points of $O$ the sum of the inner products is at least $-1$. So the last two sums are at least $4$, and the second is at least $6$ if both bonds go to the same partner. Let $S_v$ be the set of the bonds at $v$. Summing over the other points gives

- $\mathcal N(S \setminus S_v) \le \mathcal N(S)$ if $v$ has one bond, or two bonds to one partner;
- $\tfrac23\,\mathcal N(S \setminus S_v) \le \mathcal N(S)$ if $v$ has two or three bonds.

One removes all bonds step by step so that each factor $\tfrac23$ is paid for by at least three bonds. If some nucleon has one bond, or two bonds to one partner, remove its bonds at no cost. If some nucleon has three bonds, remove them at the cost $\tfrac23$. Otherwise every nucleon with a bond has exactly two bonds, to two different partners. Remove the two bonds of such a nucleon $v$ at the cost $\tfrac23$. A partner of $v$ then has one bond left. Remove it at no cost, so that three bonds are gone. At the end $\mathcal N(\emptyset) = 6^A$, and the factor $\tfrac23$ was used $k$ times with $3k \le E$. So $\mathcal N \ge (\tfrac23)^{\lfloor E/3\rfloor}\,6^A$. Multiply by $4^A$ and use (a).

*(c)* The mean of a product over $x$ is computed bond by bond. Expand $\prod(1 - t\langle x_u, x_v\rangle)$ over subsets of the six bonds. A subset in which some nucleon has an odd number of bonds has mean $0$, by $x_v \mapsto -x_v$. There remain the empty set, the four triangles and the three squares. The mean of $x^ax^b$ over $O$ is $\tfrac13\delta_{ab}$, so a cycle of length $m$ has mean $(-t)^m\cdot 3 \cdot 3^{-m}$. The sum is $6^4\,(1 - \tfrac49t^3 + \tfrac19t^4) = 144\,(9 - 4t^3 + t^4)$. At $t = \tfrac{39}{25}$ the bracket is $9 - t^3(4 - t) = 9 - \tfrac{59319}{15625}\cdot\tfrac{61}{25} = -\tfrac{102834}{390625} < 0$, and $Z$ has the same sign by (a). $\square$
