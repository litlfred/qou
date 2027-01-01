The idea is that $T^{\mathrm{Dem}}$ is $y_\lambda$ rescaled by the ratio $D_w(\lambda)/D_{w_0}(\lambda)$. The ratio is defined because its denominator is a non-empty sum of positive terms, and at $w = w_0$ numerator and denominator coincide. The work is in the denominator: the operator $\pi_{w_0}$ turns $x^\lambda$ into the Schur polynomial.

*Step 1: the operators.* The numerator $x_i f - x_{i+1} s_i(f)$ changes sign under $s_i$, so $x_i - x_{i+1}$ divides it, and $\pi_i f$ is a polynomial. It is symmetric in $x_i, x_{i+1}$, and $\pi_i$ fixes every polynomial with that symmetry, so $\pi_i^2 = \pi_i$. Clearing denominators in $\pi_i\pi_{i+1}\pi_i f$ and in $\pi_{i+1}\pi_i\pi_{i+1} f$ gives the same alternating sum over the permutations of three variables, which is the braid relation; distant operators commute. Two reduced words of $w$ are joined by braid moves (Matsumoto), so $\pi_w$ is well defined.

*Step 2: the values of $\pi_{w_0}$ are symmetric.* Every $s_i$ shortens the longest permutation, so $w_0$ has a reduced word that starts with $s_i$. Hence $\pi_i \pi_{w_0} = \pi_{w_0}$, and $\pi_{w_0} f$ is symmetric in $x_i, x_{i+1}$ for every $i$.

*Step 3: Weyl's character formula.* Let $x^\delta = x_1^{n-1} x_2^{n-2} \cdots x_{n-1}$ and let $J(g) = \sum_{\sigma \in S_n} \operatorname{sgn}(\sigma)\, \sigma(g)$. Then $J(x^\delta\, \pi_i f) = J(x^\delta f)$. To see this, write $x^\delta = x_i m$ with $m$ symmetric in $x_i, x_{i+1}$, multiply the definition of $\pi_i f$ by $m$ and apply $J$. Since $J(s_i g) = -J(g)$, the terms with $x_{i+1}$ equal those with $x_i$, and both sides double. So $J(x^\delta\, \pi_{w_0} f) = J(x^\delta f)$. By Step 2 the symmetric factor $\pi_{w_0} f$ comes out of $J$, and
$$
  J(x^\delta) \cdot \pi_{w_0} f \;=\; J(x^\delta f) .
$$

*Step 4: the tableaux.* For $f = x^\lambda$ this says that $D_{w_0}(\lambda)$ is the quotient of the alternants $\det(x_i^{\lambda_j + n - j})$ and $\det(x_i^{n-j})$. Expanding the first along one variable, with column operations, splits off that variable and leaves alternants for the partitions that interlace $\lambda$. This is the same recursion that a semistandard tableau follows when the cells with its extreme entry are removed. By induction on $n$,
$$
  D_{w_0}(\lambda) \;=\; \sum_{T} x^T ,
$$
over the semistandard tableaux $T$ of shape $\lambda$ with entries in $\{1, \dots, n\}$. This is the Schur polynomial $s_\lambda(x_1, \dots, x_n)$ \cite[I (5.12)]{macdonald1995}.

*Step 5: the denominator is positive.* At $x_i = q^{i-1}$ a tableau $T$ contributes $q^{\sum_{x \in T}(T(x) - 1)}$, which is positive for $q > 0$. There is at least one tableau, because $\ell(\lambda) \le n$: fill row $i$ with the entry $i$; then rows are constant and columns strictly increase. So $D_{w_0}(\lambda) > 0$, and the quotient $D_w(\lambda)/D_{w_0}(\lambda)$ is defined. The hook-content formula gives the same value in closed form \cite[I.3, Ex. 1]{macdonald1995},
$s_\lambda(1, q, \dots, q^{n-1}) = q^{n(\lambda)} \prod_{x \in \lambda}
(1 - q^{n + c(x)})/(1 - q^{h(x)})$, the shape that
[the hook telescope](#meqou-foundations:prop:macdonald-hook-content-telescope) gives for $y_\lambda$.

*Step 6: saturation at $w_0$.* Substituting $w = w_0$ gives
$T^{\mathrm{Dem}}(\lambda; w_0) = y_\lambda \cdot D_{w_0}(\lambda)/D_{w_0}(\lambda)
= y_\lambda$. Nothing is used about $y_\lambda$ beyond its being the given Markov coefficient. $\square$
