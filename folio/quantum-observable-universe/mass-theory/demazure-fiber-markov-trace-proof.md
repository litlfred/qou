**Scope.** Three claims are proved: the functional is well defined for $q > 0$,
it equals $y_\lambda$ at $w = w_0$, and for every $w$ it is $y_\lambda$ times a
$q$-weighted share in $(0, 1]$ that becomes $\dim V_w(\lambda)/\dim V(\lambda)$ at
$q = 1$. Two standard facts of representation theory are used and not proved here:
the Demazure character at the longest element is the full character of $V(\lambda)$,
namely the Schur polynomial $s_\lambda$, and every Demazure character is the weight
generating function of a Demazure sub-crystal $B_w(\lambda) \subseteq B(\lambda)$
containing the highest-weight element. Nothing is asserted about $y_\lambda$ beyond
its being the given Markov coefficient.

The idea is that $T^{\mathrm{Dem}}$ is $y_\lambda$ rescaled by a ratio of two positive
sums over crystal elements, the numerator running over a subset of the terms of the
denominator. Everything follows from that picture: the ratio is defined because the
denominator is a nonempty sum of positive terms, it equals $1$ when the subset is
everything, and it counts elements when every weight is set to $1$.

*Step 1: the denominator is nonzero.* At $w = w_0$ the Demazure module is all of
$V(\lambda)$, so $D_{w_0}(\lambda) = s_\lambda(x_1, \dots, x_n)$. Under the principal
specialisation $x_i \mapsto q^{i-1}$ each semistandard tableau $T$ of shape $\lambda$
with entries in $\{1, \dots, n\}$ contributes the monomial
$q^{\sum_{x \in T}(T(x) - 1)}$, which is positive for $q > 0$. There is at least one
such tableau whenever $\ell(\lambda) \le n$ (fill row $i$ with $i$), so
$D_{w_0}(\lambda) > 0$. The same value is given in closed form by the hook-content
formula \cite{macdonald1995},
$s_\lambda(1, q, \dots, q^{n-1}) = q^{n(\lambda)} \prod_{x \in \lambda}
(1 - q^{n + c(x)})/(1 - q^{h(x)})$, the same hook-content shape that
[the hook telescope](#prop:macdonald-hook-telescope) gives for $y_\lambda$. Hence the quotient $D_w(\lambda)/D_{w_0}(\lambda)$ is defined.

*Step 2: saturation at $w_0$.* Substituting $w = w_0$ gives
$T^{\mathrm{Dem}}(\lambda; w_0) = y_\lambda \cdot D_{w_0}(\lambda)/D_{w_0}(\lambda)
= y_\lambda$, the division being legitimate by Step 1.

*Step 3: the share for $w < w_0$.* Write
$D_w(\lambda) = \sum_{b \in B_w(\lambda)} x^{\mathrm{wt}(b)}$ and
$D_{w_0}(\lambda) = \sum_{b \in B(\lambda)} x^{\mathrm{wt}(b)}$. After principal
specialisation every summand is a power of $q$, hence positive for $q > 0$, and
$B_w(\lambda) \subseteq B(\lambda)$, so
$$
  0 \;<\; \frac{D_w(\lambda)}{D_{w_0}(\lambda)}
  \;=\; \frac{\sum_{b \in B_w(\lambda)} q^{\,|b|}}{\sum_{b \in B(\lambda)} q^{\,|b|}}
  \;\le\; 1,
$$
where $|b|$ is the specialised weight exponent. The lower bound holds because the
highest-weight element lies in every $B_w(\lambda)$. This is the $q$-weighted share of
$V(\lambda)$ carried by the sub-crystal cut out by $w$, and $T^{\mathrm{Dem}}$ is
$y_\lambda$ times it.

*Step 4: the classical limit.* At $q = 1$ every summand equals $1$, so each sum
counts crystal elements. Since a crystal basis has one element per basis vector,
$|B_w(\lambda)| = \dim V_w(\lambda)$ and $|B(\lambda)| = \dim V(\lambda)$, and the
ratio is $\dim V_w(\lambda)/\dim V(\lambda)$. ∎
